-- @desc Shared config file
-- @author Elio
-- @version 2.0

-- Global configuration
Config = {
    language = 'en',
    color = { r = 194, g = 163, b = 218, a = 255 }, -- Text color
    font = 8, -- Text font
    time = 5000, -- Duration to display the text (in ms)
    scale = 0.28, -- Text scale
    dist = 30, -- Min. distance to draw 
}

-- Languages available
Languages = {
    ['en'] = {
        commandName = 'ame',
        commandDescription = 'Tương tự /me, nhưng nó sẽ hiện trên đầu thay vì Chatlog.',
        commandSuggestion = {{ name = 'hành động', help = 'Ví dụ: /ame nhin quanh khu vuc Davis.'}},
        prefix = ''
    },
    ['fr'] = {
        commandName = 'me',
        commandDescription = 'Affiche une action au dessus de votre tête.',
        commandSuggestion = {{ name = 'action', help = '"se gratte le nez" par exemple.'}},
        prefix = 'l\'individu '
    },
    ['dk'] = {
        commandName = 'me',
        commandDescription = 'Viser en handling over hovedet.',
        commandSuggestion = {{ name = 'Handling', help = '"Tager en smøg op ad lommen" for eksempel.'}},
        prefix = 'Personen '
    },
}
