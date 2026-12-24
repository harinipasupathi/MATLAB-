
%% GROQ API CONNECTION TEST - CORRECTED

clc;

% Retrieve API key
apiKey = getenv('GROQ_API_KEY');

if isempty(apiKey)
    error('API key not found.');
end

% API endpoint
url = 'https://api.groq.com/openai/v1/chat/completions';

% Model
model = 'openai/gpt-oss-20b';

% IMPORTANT: Messages must be a JSON array
messages = {struct( ...
    'role', 'user', ...
    'content', 'Explain embedded systems in simple terms.')};

% Request body
requestBody = struct();

requestBody.model = model;
requestBody.messages = messages;
requestBody.max_completion_tokens = 300;
requestBody.temperature = 0.3;

% Headers
headers = {
    'Authorization', ['Bearer ' apiKey];
    'Content-Type', 'application/json'
    };

options = weboptions( ...
    'HeaderFields', headers, ...
    'MediaType', 'application/json', ...
    'Timeout', 60);

% Send request
try

    response = webwrite(url, requestBody, options);

    aiResponse = response.choices(1).message.content;

    fprintf('\n===== GROQ AI RESPONSE =====\n');
    fprintf('%s\n', aiResponse);

    disp('Groq API connection successful!');

catch ME

    fprintf('\nAPI request failed:\n');
    fprintf('%s\n', ME.message);

end
