refreshFrequency: 1000

command: """
tail -n 300 /Users/jaygurubalan/FolderSync/foldersync.log
"""

style: """
  top: 590px
  left: 20px
  width: 300px
  padding: 14px
  border-radius: 10px
  background: rgba(0,0,0,0.75)
  font-family: Menlo
  font-size: 13px
  color: #00ff9f
"""

render: (output) ->

  getStatus = (text) ->

    text = text or ""

    # 🔥 isolate latest sync session
    blocks = text.split("=== SCRIPT INVOKED")
    last = blocks[blocks.length - 1]

    # ✔ SUCCESS is absolute truth
    if /SUCCESS:/.test(last)
      return "✔ SUCCESS"

    # ❌ ERROR ONLY if explicit failure marker exists
    if /FAILED:|fatal|permission denied|ERROR:/i.test(last)
      return "❌ ERROR"

    # 🔄 active sync
    if /Sync started|Running rsync/.test(last)
      return "🔄 SYNCING"

    return "🟢 IDLE"

  status = getStatus(output)

  """
    <div>
      <div style="font-weight:bold;margin-bottom:8px;">
        Folder Sync Status
      </div>
      <div style="font-size:18px;">
        #{status}
      </div>
    </div>
  """