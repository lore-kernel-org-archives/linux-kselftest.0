Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119338;
	b=5b+Ai8U2CccRmhp4XWIUB1pdNvgmBnZBAqD6aVYEC8Elm7WRyak6CotT8aDGaYk1dZlW
	 kpFUJq5hAmBkJYL1M0OTbu6qgTA6yHqngeUCQnLeljjrpgswLrLKzFU0ovNuUXccYfL4s
	 SfPEMTWATCcI9UC85rigr9vfWwO0AybyevYxPahbgLu/M7elyRPsDJsnbVwWVrcFRc3Bp
	 wgByvw4jA2v9cP2w5oRbj4mL4JHB3VxiKOIzNTQoEAJcYrAwFZ17EAP5zHGwBZFquGkEe
	 mZXBahBJkaQFeORdg9N0lGB3O4TUx6sV1v7P9hJISAt2zDw4Ov+GDp4h8WLRtHmRH9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CzUoR0DU3oOuIWVldJ3dC4xKiXZOfd/ggUBlw9Pojms=;
	b=tZ8cKer3cFILpejn0+p/1SIs6qqSs9T/A4CP2n0WHLwpVd20F9PwLDtpx25TTBEdUQOk
	 0uDYvVbW16xhKmuKMhNQppYLfpze93SBC3v3vr43UC7fCYIfeZziun8jzAwe9tP6TZNQJ
	 bLoQ3APsNVDFMEfBplTP8IuV51XMDkur2YcBlr0ZKfYkEr4zbBgDfFFUquie5R79iGk87
	 JaWaIs64FnDtVOEKEur+qpaJWQPXGYAZiT+NWhsaFyhtNnJFinVOjQS6xJM5KCLrzblGY
	 Yni92xst9d8W3NoVjQKYJEcKzKQdzJWXQVVMfRLB2Hxqr/2CJ0psC5xz35YfDHUWW4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojpdZ8EN;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60613606A336
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 13:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60613606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojpdZ8EN
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so3207530c88.0
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 05:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119337; x=1798724137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CzUoR0DU3oOuIWVldJ3dC4xKiXZOfd/ggUBlw9Pojms=;
        b=ojpdZ8ENcCeGhLK+T734WDtobeMoK/0eeiyHE7o3lRKeR5XJGst3q+HJlWpOf/v/db
         h26CLvxZcmQw9bPxTmYPXl4B/RQojH1Q7YLJzZRrfqtSYeQ2n18toMGbSwBjZYAxNEaj
         tgN1EUrvf9KyMVygTAm1md5VzXTqcrKdx8oV64/OmVMX3dFShEEnb4hCLyDfhXojVdEU
         JayvBUoBdPLvwSab6lqHsJW1y1IAu2f8d6RSRBwJp1ykoryqKnDxvzpXytFuxYFkvg9o
         8CQxz8ZDctMXqkCiFZOFiVq4QqAxLJx9Et2Ry9wcPJs49sO3ipZIYVApdBbLWw5YHAt+
         G9ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119337; x=1798724137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzUoR0DU3oOuIWVldJ3dC4xKiXZOfd/ggUBlw9Pojms=;
        b=NKaJ6Rxuf35aC4QhkcSEVvCBGeUdubHIINizuPfWM/0ncNLCc3KTks7vYAKZCCjL1J
         T9hzGgeNF02wr4JYMzykqIenUyMRL4SK5kG6mNJX2Nf1tCbXrkTNVhnLnxXyYZQBWE0i
         qHYjqMweMUHISs2y6vMJOSvaAG1vxc3ByHevV5t5O1Z9lalD8AEg7m+294abflm6pPV2
         WD5mGy3JW+nqq7o2xHm/n/xAEMVt7Cd1LcW+gj4MvYo0HKyUxU91ypYY0hNrNNTGxUUX
         odhyZ3ADHVTLNUMqgRpORofq346+CyMaUHheWV62GAagnQuRc4gabHvJSXiSbJNn7Mdx
         zEFA==
X-Forwarded-Encrypted: i=1; AL+hErG9/JylSV7R5lkK0gdcAsriRWYGRFojPV2gSEC9ztlwrFtU5vOtZU9YqUUIsvNO92LRmacpiMD5/56TeRozf9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYtPuP78BxvijYeSC4ds6l0BuCjy5LBtjjTLxQUJ+3Z4k+Nz7w
	2hipRu1uItuHBWpZfkdY+1NnTopGU5XYJVG3My7qgVvyYAh3CuUop4J5
X-Gm-Gg: AZFdTZfxfnWO8l3EDZRkwqa8vTVXWA03oa9vyvyz9JMLWVtMjKTwV4ZMz+HZOAd1ojv
	ORdia0yavov2zz+cB/ny3Q0JNtj+glSSPLl3MjXv0KMDFmD66CrEnTcLPLUUzVKGi1sdl4p7NoW
	uv4/5fnAkGH6I+hvJEmyM6K23cQXxdtuMemI61cUwGkcxIxCiDXAQMFV6kQSFeHYqIZZKKqodZY
	o+O5PeCqrRB+EPdrMa0K8ovS2ELe8hRX+jKh1rIw9ddjAR21j98WMzt9btm7BgAgcMXJvZXLqDC
	4zs2uJjGxoks6HfNhs5f+n1yaMsM9E7XuQNUNrYjDRlXdN0vVoKexlgXKSIUtIqmO1lYJdqaUpZ
	6VOiObUU0W4KBcDIKL7MprcOnwRdoSgpna3XRraCh4tmlEa6gYxWaAOM/IoMK2z1bp3isGHn9sd
	j4pMBK3c4xqG6iRchDkBVobytsojYSeKFn1PWcoGkidDNiAD02dtrdwSt9XjAPLm7D+LsyTNHuT
	ZDqyo5bI1ENtBVXYN/+hjOa0aMYDsOWjJnpLBOYe5vQMZkLSn/f1sixy8wR13w6xZmtgGI2Ln9M
	wdS/oV+V97PlCmaYRGDaxg6d2NlmUtnBbQvxfMCEdq2JGgOyLtPKq3+VZdy0SYHEY+A=
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr7318971c88.1.1798119337267;
        Thu, 24 Dec 2026 05:35:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm48603738c88.12.2026.12.24.05.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:35:36 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] selftests/ftrace: Add test for kprobe event on module init function
Date: Thu, 24 Dec 2026 20:35:29 +0700
Message-Id: <20261224133530.1386156-1-congnt264@gmail.com>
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

Add a test that defines a kprobe event on an __init function of a
module while the module is not loaded, then loads the module and checks
that the event is recorded. It uses trace_event_init() of the
trace-events-sample module, like the other module tests.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 .../test.d/kprobe/kprobe_module_init.tc       | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc

diff --git a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc
new file mode 100644
index 000000000000..f0513227cce0
--- /dev/null
+++ b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc
@@ -0,0 +1,35 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0
+# description: Kprobe dynamic event - probing module init function
+# requires: kprobe_events
+
+rmmod trace-events-sample ||:
+if ! modprobe trace-events-sample ; then
+  echo "No trace-events sample module - please make CONFIG_SAMPLE_TRACE_EVENTS=m"
+  exit_unresolved;
+fi
+if ! rmmod trace-events-sample ; then
+  echo "Failed to unload module - please enable CONFIG_MODULE_UNLOAD"
+  exit_unresolved;
+fi
+
+MOD=trace_events_sample
+FUNC=trace_event_init
+
+:;: "Add an event on a module init function while the module is not loaded" ;:
+
+echo "p:event0 $MOD:$FUNC" > kprobe_events
+test -d events/kprobes/event0 || exit_failure
+echo 1 > events/kprobes/event0/enable
+clear_trace
+
+:;: "Load the module, which means the init function should be recorded" ;:
+
+modprobe trace-events-sample
+grep "event0:" trace || exit_failure
+
+:;: "Remove the module and check the event is not locked" ;:
+
+rmmod trace-events-sample
+echo 0 > events/kprobes/event0/enable
+echo "-:kprobes/event0" >> kprobe_events
-- 
2.25.1

