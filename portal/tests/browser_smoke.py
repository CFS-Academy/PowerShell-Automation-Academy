"""Run from portal root with preview server at port 4173.
pip install playwright; playwright install chromium
"""
import os,json
from pathlib import Path
from playwright.sync_api import sync_playwright,expect
with sync_playwright() as p:
    args={'headless':True,'args':['--no-sandbox']}
    if os.environ.get('CHROMIUM_PATH'): args['executable_path']=os.environ['CHROMIUM_PATH']
    browser=p.chromium.launch(**args)
    page=browser.new_page(viewport={'width':1440,'height':900})
    errors=[]
    page.on('pageerror',lambda e: errors.append(str(e)))
    page.goto(os.environ.get('BASE_URL','http://127.0.0.1:4173'))
    page.get_by_placeholder('Ej. Fabian').fill('Fabian')
    page.get_by_role('button',name='Entrar a la academia').click()
    expect(page.locator('.module-card')).to_have_count(12)
    expect(page.locator('.module-card').nth(1)).to_be_disabled()
    if os.environ.get('SCREENSHOT_DIR'):page.screenshot(path=os.environ['SCREENSHOT_DIR']+'/ps-dashboard.png')
    page.get_by_role('button',name='Continuar misión').click()
    for i in range(1,13):
        expect(page.locator('.lesson')).to_have_count(6)
        expect(page.locator('.lab-detail')).to_have_count(3)
        page.get_by_role('tab',name='02 Practica').click()
        for n in range(3):
            task=page.locator('.task').nth(n)
            task.get_by_role('button',name='Ver pista').click()
            command=task.locator('pre').inner_text().strip()
            page.locator('#command').fill(command);page.locator('#command').press('Enter')
            expect(task).to_have_class('task task-done')
        if i==1 and os.environ.get('SCREENSHOT_DIR'):page.screenshot(path=os.environ['SCREENSHOT_DIR']+'/ps-mission.png')
        page.get_by_role('button',name='Ir a evaluación').click()
        bank=json.loads(Path(f'src/data/m{i}.json').read_text())['quiz']
        if i==1:
            page.get_by_role('button',name='Banco completo').click()
            expect(page.locator('fieldset')).to_have_count(len(bank))
            page.get_by_role('button',name='Reto de misión').click()
        n=len(bank);indices=[0,n//4,n//2,n*3//4,n-1]
        for j,a in enumerate(indices):page.locator('fieldset').nth(j).locator('input').nth(bank[a]['answer']).check()
        page.get_by_role('button',name='Validar evaluación').click()
        expect(page.get_by_role('heading',name='✓ Misión completada')).to_be_visible()
        page.get_by_role('button',name='Siguiente misión' if i<12 else 'Volver al centro de mando').click()
        print('Misión',i,'aprobada')
    expect(page.locator('.module-card.complete')).to_have_count(12)
    page.reload()
    expect(page.locator('.module-card.complete')).to_have_count(12)
    expect(page.locator('.stat .rank')).to_have_text('Automation Architect')
    mobile=browser.new_page(viewport={'width':390,'height':844},is_mobile=True,has_touch=True)
    mobile.goto(os.environ.get('BASE_URL','http://127.0.0.1:4173'))
    mobile.get_by_placeholder('Ej. Fabian').fill('Mobile')
    mobile.get_by_role('button',name='Entrar a la academia').click()
    assert mobile.evaluate('document.documentElement.scrollWidth <= innerWidth')
    mobile.get_by_role('button',name='Continuar misión').click()
    mobile.get_by_role('tab',name='02 Practica').click()
    assert mobile.evaluate('document.documentElement.scrollWidth <= innerWidth')
    assert not errors,errors
    print('PASS: 12 misiones, 36 retos, 60 respuestas, banco completo, persistencia y móvil')
    browser.close()
