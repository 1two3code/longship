# Development Focus & Priorities

## Current Sprint Goals
1. **Establish Entity System Foundation**
   - Create `src/entities/` directory structure
   - Define JSON schema for different entity types
   - Set up asset management for images

2. **Enhance Test Bed Core Features**
   - Implement entity loading and management
   - Add external function support for Ink stories
   - Create entity display system in UI

3. **Improve Narrative Development Workflow**
   - Streamline Ink story writing process
   - Add entity reference capabilities in stories
   - Implement random encounter system

## Immediate Next Steps
1. **Entity System Setup**
   - Create entity JSON templates (character, item, location)
   - Set up asset folder structure
   - Implement entity loader in test bed

2. **Ink Integration Enhancement**
   - Add external functions for entity access
   - Implement entity display triggers
   - Test entity-story integration

3. **UI Improvements**
   - Add entity browser page
   - Enhance story display with entity assets
   - Improve choice interface

## Quality Assurance Priorities
- **Story Logic Testing**: Ensure all branches work correctly
- **Entity Integration**: Verify entities display properly during story execution
- **State Management**: Test save/load functionality
- **Random Encounters**: Validate chance-based story elements

## Technical Debt to Address
- Code organization in `src/app/`
- Error handling for missing entities/assets
- Performance optimization for asset loading
- Documentation of external functions

## Success Metrics
- [ ] Can write Ink stories that reference entities
- [ ] Test bed displays entity assets during story execution
- [ ] Entity browser shows all defined entities
- [ ] Random encounters work reliably
- [ ] Story state persists correctly
