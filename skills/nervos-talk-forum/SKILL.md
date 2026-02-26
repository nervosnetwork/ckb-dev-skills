---
name: nervos-talk-forum
description: Automated operations for Nervos Talk forum (talk.nervos.org). Use when user needs to login, browse posts, reply to discussions, or interact with the CKB community forum. Handles authentication, navigation, posting, and reading forum content via browser automation.
---

# Nervos Talk Forum Automation

Automated browser operations for Nervos Talk (talk.nervos.org) - the official community forum for Nervos/CKB ecosystem.

## Capabilities

- **Login**: Automated login with saved credentials
- **Browse**: Navigate and read forum posts
- **Reply**: Post replies to discussions with custom content
- **Monitor**: Check notifications and new messages

## Prerequisites

- OpenClaw browser must be available (use profile "openclaw")
- HTTPS proxy should be configured if needed for forum access
- User must provide forum credentials if not already logged in

## Quick Reference

### Login Flow
1. Open browser with `profile="openclaw"`
2. Navigate to `https://talk.nervos.org/login`
3. Fill email/username field (ref pattern: textbox with email placeholder)
4. Fill password field (ref pattern: textbox with password placeholder)  
5. Click Log In button
6. Wait for navigation to complete

### Reply Flow
1. Navigate to target post URL
2. Click "开始撰写此话题的回复" (Start writing reply) button
3. Type content in the text editor (ref pattern: paragraph/textarea)
4. Click "回复" (Reply) button to submit
5. Handle any confirmation dialogs (e.g., "帖子需要审批" - post needs approval)

### Key UI Patterns

**Login Page Elements:**
- Email field: `textbox "Email / Username"`
- Password field: `textbox "Password"`
- Login button: `button "Log In"`

**Post Page Elements:**
- Reply trigger: `button "开始撰写此话题的回复"`
- Text editor: `paragraph` (contains placeholder text about markdown)
- Submit button: `button "回复"`
- Close/Cancel: `button "关闭"`

**Common Dialogs:**
- Post approval: dialog with text "帖子需要审批" (post needs moderator approval)
- Confirmation button: `button "确定"`

## Workflow Examples

### Example: Login and Reply to a Post

```
# 1. Open browser
browser action=open profile=openclaw targetUrl=https://talk.nervos.org/login

# 2. Fill credentials  
browser action=act profile=openclaw request={"kind":"type","ref":"EMAIL_REF","text":"user@example.com"}
browser action=act profile=openclaw request={"kind":"type","ref":"PASSWORD_REF","text":"password123"}

# 3. Submit login
browser action=act profile=openclaw request={"kind":"click","ref":"LOGIN_BUTTON_REF"}

# 4. Navigate to post
browser action=navigate profile=openclaw targetUrl=https://talk.nervos.org/t/POST_ID

# 5. Open reply editor
browser action=act profile=openclaw request={"kind":"click","ref":"REPLY_BUTTON_REF"}

# 6. Type reply content
browser action=act profile=openclaw request={"kind":"type","ref":"EDITOR_REF","text":"Your reply content here..."}

# 7. Submit reply
browser action=act profile=openclaw request={"kind":"click","ref":"SUBMIT_BUTTON_REF"}

# 8. Handle approval dialog if shown
browser action=act profile=openclaw request={"kind":"click","ref":"CONFIRM_BUTTON_REF"}
```

### Example: Check Notifications

After login, look for:
- `link "X 条新消息通知"` in the navigation bar
- Click to view notification details

## Important Notes

- **Post Moderation**: New posts/replies often require moderator approval before being visible
- **Rate Limiting**: Be respectful of forum rate limits; don't spam
- **Content Guidelines**: Follow forum rules - no price speculation, no spam, quality contributions only
- **Proxy Usage**: If forum is inaccessible, use HTTPS proxy via environment variables

## References

- [Forum Structure](references/forum-structure.md) - Categories, tags, and navigation patterns
