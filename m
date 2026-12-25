Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183578;
	b=sdecOqDzT6u0/37yWO8O/2VYeDQ4ST9gvK/NW373J4ffbOKHUZRGkcdyGwuoJBTH3tkg
	 WWx48Nmk/PkaOGTkVl/XmaSVGdDJ1BrO7/oqGzjfdV6dGqWmBGWvG+te/c3o2/E0phZH+
	 DmBwtBTCUWfOqtewFWI2eHNGxJicrhdZsw78eKJVFOr9qLW2PsF3maIn5wj4Na1tVJV/i
	 MyH9mo8KEJ6b/CcaB0g/pnDegVHn8DK7dbbhTGS67v2o9kq8UtbYiBWL3Z/T4E4VGXAT7
	 Rmazk6gi9KRkfh+XUDAP073S2q3XLMvzlwzduZ/BJ05052txPfTH+RhaFfv3bfYoXLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9MmVXkmF1X8jEKGz3dkU1mSwuaX71kHJi54L4D/+MBs=;
	b=rS09Ap6BlVXQqkEr9o33wiZK6W9commmlxp5bkHnbpQ6NLnDsoS8C6UFeYVCTM/TB4pk
	 X6qzOTPW0+RQOQ6K3G1/5nYxyFcLM8CsrNee8f0nFKgUvT45k583wSDXumfejaaVjCmrw
	 Kiz0WSt21FJDKOOvxRmbSepchOGdSlflf8czI9kxDlYTiNULON3Ji4f9xbqOoocAwkXiP
	 kp8d34rpMggt7CKBk6RYpYM14I5lvK8N7qwv8MSKGUojOmnlbFzYpoOkb13/jq0b+sPxq
	 EtwOvdwAzwBvp5wDquR+4yfxRXIdqy0DmJMGITyp8NApyjWSKz/DN3kYDPPPlK/2eTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSUPOY9e;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB548606A31A
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 07:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB548606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSUPOY9e
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2119827c88.0
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 23:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183577; x=1798788377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MmVXkmF1X8jEKGz3dkU1mSwuaX71kHJi54L4D/+MBs=;
        b=xSUPOY9erkiCXE8+BnW3PvYSvK8Fyq+evzeukfxRzMGn4vxKq5dzF1AwKXkOeXBz0n
         nl4A0+lgJ2Z08iXKcXKXEU85zRpLnpw6Ze2lBVSgNEwaFEcPvuff6bAvm/xbezLblzgw
         NSnOtwdr2jFTH/VMOkRn97mcssBaXoRW7NEtQzC6RLH4H/94LBQswVVQCsMuhH13e6hL
         O/Bmzkd2FDuU0nHeh9f47az7BQpd4CykjtF45EXR6mgwpbDSC2lK0Bw++6UCD4iV+WdY
         R36BhT6jtvag3ameUZaFeog9bE6x5vuL4Lv/AjGwkg43VBq63Y2AAjoVGAqyxFXalnoG
         Z8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183577; x=1798788377;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MmVXkmF1X8jEKGz3dkU1mSwuaX71kHJi54L4D/+MBs=;
        b=FasAKHsqLksXYCk0LTGQC//qevg4Ct+tuUUcNaFc1UhaTXftrcpqNZ5J+CnPinjg3L
         6OgGDeQZkbTFRjfudMNHJSlQ639ACoK9PcVhtrcehrxnYFTeGx9YQ+MNslY57vWRJTg/
         Rv/Ug2/iaaVhtKFH260jXf5uKErLY0CjRyiIMgdFrSLWUaMYYhVBOt1XlgaI5OkbrXQt
         epMVBZTlf4PJsJXtaX24noufeIelvox6M7KBBauRcnZ2lmfiWjV17EVSSHvSdGzXWF1x
         +a1JBhuJ5yvAept7pklGMmgCx1VWA8loXgFTrBywNC1eMFSzkurVrU7iC7Qs7Tstnhig
         xQDQ==
X-Forwarded-Encrypted: i=1; AL+hErFMRj4Hm43KV2oAteGcJOAdUuOPPMlOxpB0Uet+Crwjm9SM5Rkt5qQQC20mCEI/zp4TWhlU6bMzlHOH5cAmv1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuNdYfUVncxCOe/jtCI8cFL6s3q+zF2au8VTqifdzVTakWni/X
	E/nnNd+Mnp8z2v2CoKXYaCJFYOWwJ8uRMhLVlyYzDTSm/qoUSLqmjZvp
X-Gm-Gg: AZFdTZfMrZTt/UySDpwkJ2fERXS+fRrHoBuE7eyDcnPr9s0ncNsCiBoIpu/flPecRBP
	eaJL//7RUL4REB0CDRN39th0x2WVsAcs8QEv9vfTMWlp5Hq5Nn4/gmmEO3iUVCse4rxli04WOFu
	u6nkFZE0DN/9RjiDaVEmyDU3VXjckk2CuUN8b17o/t/2no+/bQwXlH8E32YPqCfzlGnR023/6Lp
	nnKhFXySrG48ZLg9SHjfSz58Y8sxxPYMXdY7Z92aP6hkd/l9ne3Ys6twkPfD/MEqjXZoXeN9s9j
	t/9+tz2vOLHTeMt99XUiBLKkClvSDbIc0JJZjwcQAgwufYck19f1NOw7DDK7d/q0i+asv1vadBW
	TWYK9W3Voh98YussnXaFIJb7N2jp+DSNrDLCzK+zv3SKalflSfGoG799ncKGIWlNy48p9UBzSLM
	akb3+GnrTU5Gc5O5jw9JqTMFY8TNPpfM+BivA5U6Gz734JxR/xNx/lNm+iJf6AifEW4lxWhH0tY
	PYUuSGPM8d3/tlHOZ62Legv6Z/FIXdEtpMRNwXvJxL4ASHSr+pAeJWRIfX+o0RbkdYwIpj2Wfsd
	OfQ3GGgVDIN7Yd4YYz0t8ZXBUhMTJh/47CARGr1l7RwObg==
X-Received: by 2002:a05:701b:4594:10b0:1a6:53cc:7454 with SMTP id a92af1059eb24-1c9b94dfe3cmr9488498c88.27.1798183576662;
        Thu, 24 Dec 2026 23:26:16 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm64490575c88.11.2026.12.24.23.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:26:16 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] selftests/ftrace: Test kprobe event on module init function
Date: Fri, 25 Dec 2026 14:26:09 +0700
Message-Id: <20261225072610.243810-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Extend kprobe_module.tc to also define a kprobe event on
trace_printk_init() (an __init function) while trace-printk is
unloaded, enable it, reload the module, and check that the event is
recorded. Also add an EXIT trap so a failure does not leave
trace-printk loaded.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Fold the module __init test into existing kprobe_module.tc using
  trace_printk_init() instead of adding a separate test file (Sashiko).
- Use exit_fail instead of exit_failure and add an EXIT trap to unload
  trace-printk on failure (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261224133530.1386156-1-congnt264@gmail.com

 .../selftests/ftrace/test.d/kprobe/kprobe_module.tc   | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module.tc b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module.tc
index 4b32e1b9a8d3..75a86563fdec 100644
--- a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module.tc
+++ b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module.tc
@@ -9,6 +9,7 @@ if ! modprobe trace-printk ; then
 m"
   exit_unresolved;
 fi
+trap 'rmmod trace-printk >/dev/null 2>&1 ||:' EXIT
 
 MOD=trace_printk
 FUNC=trace_printk_irq_work
@@ -45,14 +46,22 @@ test -d events/kprobes1/event1
 :;: "Check posibility to defining events on unloaded module";:
 echo "p:event2 $MOD:$FUNC" >> kprobe_events
 
+:;: "Add an event on a module init function while the module is not loaded" ;:
+echo "p:event3 $MOD:trace_printk_init" >> kprobe_events
+test -d events/kprobes/event3 || exit_fail
+
 :;: "Target is gone, but we can prepare for next time";:
 echo 1 > events/kprobes1/event1/enable
+echo 1 > events/kprobes/event3/enable
 
-:;: "Load module again, which means the event1 should be recorded";:
+:;: "Load module again, which means the event1 and event3 should be recorded";:
 modprobe trace-printk
 grep "event1:" trace
+grep "event3:" trace || exit_fail
 
 :;: "Remove the module again and check the event is not locked"
 rmmod trace-printk
 echo 0 > events/kprobes1/event1/enable
 echo "-:kprobes1/event1" >> kprobe_events
+echo 0 > events/kprobes/event3/enable
+echo "-:kprobes/event3" >> kprobe_events
-- 
2.25.1

