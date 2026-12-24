
%% GROQ API CONNECTION TEST

clc;

% Retrieve API key securely
apiKey = getenv('GROQ_API_KEY');

if isempty(apiKey)
    error('GROQ_API_KEY not found. Check your environment variable.');
end

% Groq API endpoint
url = 'https://api.groq.com/openai/v1/chat/completions';

% Select model
model = 'openai/gpt-oss-20b';

% Create a test message
messages = struct( ...
    'role', 'user', ...
    'content', 'Explain what an embedded system is in simple terms.');

% Prepare request
requestBody = struct();
requestBody.model = model;
requestBody.messages = messages;
requestBody.temperature = 0.3;
requestBody.max_completion_tokens = 300;

% Configure HTTP headers
headers = {
    'Authorization', ['Bearer ' apiKey];
    'Content-Type', 'application/json'
    };

options = weboptions( ...
    'HeaderFields', headers, ...
    'MediaType', 'application/json', ...
    'Timeout', 60);

% Send API request
try

    response = webwrite(url, requestBody, options);

    % Display AI response
    aiResponse = response.choices(1).message.content;

    fprintf('\n===== GROQ AI RESPONSE =====\n');
    fprintf('%s\n', aiResponse);

    disp('Groq API connection successful!');

catch ME

    fprintf('\nAPI request failed:\n%s\n', ME.message);

end
