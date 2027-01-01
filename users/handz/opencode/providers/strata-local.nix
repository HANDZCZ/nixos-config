{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.settings.provider."strata-local" = {
      npm = "@ai-sdk/openai-compatible";
      name = "Strata (local)";
      options = {
        baseURL = "http://127.0.0.1:8080/v1";
      };
      models = {
        qwen4-35b-a3b-gsq-rco-iq3_xxs = {
          name = "Qwen4-35B-A3B-abliterated";
          variants = {
            low =   { settings = { reasoningEffort = "low"; }; };
            high =  { settings = { reasoningEffort = "high"; }; };
            xhigh = { settings = { reasoningEffort = "xhigh"; }; };
          };
          limit = {
            context = 220000;
            input = 215904;
            output = 27500;
          };
        };
      };
    };
  };
}
