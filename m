Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796089;
	b=ZRuMndJgPK+Old4M2FJNI7ZSirPsDCpgehwGqLjOexQHeTcAQIMsTJAPSO0DmqdxPFiz
	 xID36O9RIvr/7AupK8wUHPedh+Fz8lWtrwp7kAScaR6cip2TwhtdfvkVv8HCJCdFrHXuc
	 k9BP7MXZ29Mc2Lw5zYA9fTTFp3ffQV21Dl3LxVDDXq57zJJqODsmBRAUPQkeBFbeR41W4
	 2C3ZvE/9YglyXbbx4WfNHsSpm6CwR+uRg4kkp6mF0CXsGOJMG2MqFD44ZG++yOnCrWR8E
	 NBrMQbM0b2Ij8bGO3mJkwZmF5+m+dvRtWcG5gz62BDJubdzGPQu0bBAJmNvUiyXLUkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=haYHVqOdSJWLOSTMuRpxM3MMIFqpBTz7Ye3lqe1lBwc=;
	b=EoTxYQEYcV2rfd5749c9oYYLTdKZ9JRcxNeRVXxCxMJUBfw/H/4K5caXGDjoBYpkGMim
	 o3C7bBifyg8pIZBO+H9p/j4fbFRGr1a+s7eqTuB/BiVnw1kJiCOQk3LViubcJZ8vp/s8h
	 +ZThpVgc4gfD7cMYDOf8U2RMyD0C5kck2YpnKgb1sspfAw4/hQo3+NXaOOUeIH9yxyyil
	 IeEFUMnFHjb69hoKHdvluYnmp0lXJyUjVpzQQO5kMUO7HYXkXE6Iq5YZcWPHwcuqNRD1M
	 DQNlfcfOqgtFvx/f7rUOu3Vwk83hO1VSTn2HG3sHqwh5t/PAefa96HMIAVyNYw7Laqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPUNAavQ;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1B1606A684
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 09:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B1B1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPUNAavQ
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so16198374eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 01:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796089; x=1799400889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=haYHVqOdSJWLOSTMuRpxM3MMIFqpBTz7Ye3lqe1lBwc=;
        b=lPUNAavQV4GqPFIoLisVgoSoFZKys6Lg6DF+qdw6q9VusDHlMbyXPaUl+8w5goAMP0
         dWh5DPWvYmAoEU+VWHaoNPB5NmNu9MPSAhkkOy5IbLcRgLfx82k3uitHe+g63BtmvG2N
         OQg7xPz6ESYs7Gx8TG+bwLwoElO//yM8sdqeF6noeXb1jZC2zcn6SeM+JFPYMPQzQDg0
         w7deL/tCy0QU8Va7HHp2rMmayFQlh0mhPf0/qt1Ti/qqWK0C+mHy231FNMTW6CXaQV4N
         oTSPQOVZzDXUySbsp6h2BgdjeYSyV0SaXYU8maKoTFf0r4tyd3wVA3WUdJG4Rkegn3th
         3I2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796089; x=1799400889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=haYHVqOdSJWLOSTMuRpxM3MMIFqpBTz7Ye3lqe1lBwc=;
        b=CiN76LEMFxgThmA6DPhYpXlhJ4RyJjghD9eQLHsxNe/sCKAYdQ3kxhWNn7X4qlYA8A
         W9S33nW67c6seO/iH4LHf+csoPN+nFePs1d+AVWbGvlOn+tvS+dZGA1yU8tbIlH1e74c
         KoRbvzPmgK43M4PDTUz0L+cTVwf1IRXOSbvDgDQkC+KzEru2dyb/wG+AAVVbqTfziHhO
         zdTv75jKt8XbQLT27TEjr/Y9d3wFeooakiiedIwZS4IP4cuHCvN7g7KJkbW2FqLhW+T6
         yZCtlpXjavXG9gGr4ercvD3nqucepuUtPxRLhCbPhYWO/VhY5S/iNpVLTC2rkUbPZUWL
         ya7g==
X-Forwarded-Encrypted: i=1; AL+hErEOEmQAqVZgpL4M4MiKeNzMZ8DDcrY6sMBOz4t/PCgeA95QNhnSTIIdfLhq2khgTgQdvYOZzYKYJJgUE4z7eRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsHNstidogN5+06zboJHp5MGGZF883H/Owwfacxc7d2I7XljUv
	BBICo/Df2k3+SJwr3o/t4PmbQQbj2HlAXIgtnxTk2e5wMdY0kzBJGqnT
X-Gm-Gg: AZFdTZeNtBTkffzPD1RuD8NPPd+1RNNjTZ2ADonEjIeJjLyUhBzsXZwLLEOjgLZcYhy
	8MSDxapWQVNxjVJWrGjGAvpnIB60/xL10XE4tpbXuVkhY5n9r2K+j2xj6XTIjztbPkC3Sa+QT+j
	rSvnrTBx3Gg0bQkyBkJs5gjaTQ+NMHhMKMx1OHq6VQPIFiByL4S0S9xlcHOUX3IYztNKE5jzRYq
	WBs7WXLMXcdjxYax9fBX2BpwbGchcHcvQVggKuNXnP2DvldqqWLDlx8MnIaFdTz7Ewwgo/NaZTR
	b8IooJJZ8cU1MvcolfPg1i3kD8q5WFzFzx+BXTX3y/Anf0vY/gXBzrnozDq3Fn/eIXSOmANfm2r
	w+gHtElTQjlaDKMR2TMf39qN0OZUwJfSKIrhLNs5ukwanqEoCfacdwXpUouiG16Ti6nm0Ng4x0A
	MBkeeZznf1XSuvfTSZ0H+xhj56fD5BZLcJbBEmCz3+yFVRJS4BeDnz26TJo+1C/358TjcJrBzCw
	HmHBob8kzjNx4py4ZG2pfhidLtYA/hibq6C2fGbR7A0wAYN2wyA8gzEI4UfjdNRhdqJ2Q0ygSqM
	6+OJdNAU8J1z4GEcfZChg2l3/EhmpW1JtiWKAhc4gTV76w==
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr44712464eec.14.1798796088737;
        Fri, 01 Jan 2027 01:34:48 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:48 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Seokwoo Chung <seokwoo.chung130@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 5/5] selftests/ftrace: Add accept cases for fprobe list syntax
Date: Fri,  1 Jan 2027 16:34:22 +0700
Message-Id: <20270101093422.1854878-6-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101093422.1854878-1-congnt264@gmail.com>
References: <20270101093422.1854878-1-congnt264@gmail.com>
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

From: "Seokwoo Chung (Ryan)" <seokwoo.chung130@gmail.com>

Add fprobe_list.tc to test the comma-separated symbol list syntax
with :entry/:exit suffixes and wildcard patterns. Four scenarios are
covered:

  1. List with default (entry) behavior and ! exclusion
  2. List with explicit :entry suffix
  3. List with :exit suffix for return probes
  4. Wildcard pattern with ! exclusion

Each test verifies that the correct functions appear in
enabled_functions and that excluded (!) symbols are absent.

Signed-off-by: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 .../ftrace/test.d/dynevent/fprobe_list.tc     | 116 ++++++++++++++++++
 1 file changed, 116 insertions(+)
 create mode 100644 tools/testing/selftests/ftrace/test.d/dynevent/fprobe_list.tc

diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_list.tc b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_list.tc
new file mode 100644
index 000000000000..ba0fb9de0656
--- /dev/null
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_list.tc
@@ -0,0 +1,116 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0
+# description: Fprobe event list syntax and :entry/:exit suffixes
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[:entry|:exit] [<args>]":README
+
+# Setup symbols to test. These are common kernel functions.
+PLACE=vfs_read
+PLACE2=vfs_write
+PLACE3=vfs_open
+
+echo 0 > events/enable
+echo > dynamic_events
+
+# Get baseline count of enabled functions (should be 0 if clean, but be safe)
+if [ -f enabled_functions ]; then
+	ocnt=`cat enabled_functions | wc -l`
+else
+	ocnt=0
+fi
+
+# Test 1: List default (entry) with exclusion
+# Target: Trace vfs_read and vfs_open, but EXCLUDE vfs_write
+echo "f:test/list_entry $PLACE,!$PLACE2,$PLACE3" >> dynamic_events
+grep -q "test/list_entry" dynamic_events
+test -d events/test/list_entry
+
+echo 1 > events/test/list_entry/enable
+
+grep -q "$PLACE" enabled_functions
+grep -q "$PLACE3" enabled_functions
+! grep -q "$PLACE2" enabled_functions
+
+# Check count (Baseline + 2 new functions)
+cnt=`cat enabled_functions | wc -l`
+if [ $cnt -ne $((ocnt + 2)) ]; then
+	exit_fail
+fi
+
+# Cleanup Test 1
+echo 0 > events/test/list_entry/enable
+echo "-:test/list_entry" >> dynamic_events
+! grep -q "test/list_entry" dynamic_events
+
+# Count should return to baseline
+cnt=`cat enabled_functions | wc -l`
+if [ $cnt -ne $ocnt ]; then
+	exit_fail
+fi
+
+# Test 2: List with explicit :entry suffix
+# (Should behave exactly like Test 1)
+echo "f:test/list_entry_exp $PLACE,!$PLACE2,$PLACE3:entry" >> dynamic_events
+grep -q "test/list_entry_exp" dynamic_events
+test -d events/test/list_entry_exp
+
+echo 1 > events/test/list_entry_exp/enable
+
+grep -q "$PLACE" enabled_functions
+grep -q "$PLACE3" enabled_functions
+! grep -q "$PLACE2" enabled_functions
+
+cnt=`cat enabled_functions | wc -l`
+if [ $cnt -ne $((ocnt + 2)) ]; then
+	exit_fail
+fi
+
+# Cleanup Test 2
+echo 0 > events/test/list_entry_exp/enable
+echo "-:test/list_entry_exp" >> dynamic_events
+
+# Test 3: List with :exit suffix
+echo "f:test/list_exit $PLACE,!$PLACE2,$PLACE3:exit" >> dynamic_events
+grep -q "test/list_exit" dynamic_events
+test -d events/test/list_exit
+
+echo 1 > events/test/list_exit/enable
+
+# Even for return probes, enabled_functions lists the attached symbols
+grep -q "$PLACE" enabled_functions
+grep -q "$PLACE3" enabled_functions
+! grep -q "$PLACE2" enabled_functions
+
+cnt=`cat enabled_functions | wc -l`
+if [ $cnt -ne $((ocnt + 2)) ]; then
+	exit_fail
+fi
+
+# Cleanup Test 3
+echo 0 > events/test/list_exit/enable
+echo "-:test/list_exit" >> dynamic_events
+
+# Test 4: Wildcard pattern with exclusion
+echo "f:test/list_wild vfs_read*,!$PLACE" >> dynamic_events
+grep -q "test/list_wild" dynamic_events
+test -d events/test/list_wild
+
+echo 1 > events/test/list_wild/enable
+
+grep -q "vfs_read" enabled_functions
+! grep -q "^${PLACE}\b" enabled_functions
+
+cnt=`cat enabled_functions | wc -l`
+if [ $cnt -le $ocnt ]; then
+	exit_fail
+fi
+
+# Cleanup Test 4
+echo 0 > events/test/list_wild/enable
+echo "-:test/list_wild" >> dynamic_events
+
+cnt=`cat enabled_functions | wc -l`
+if [ $cnt -ne $ocnt ]; then
+	exit_fail
+fi
+
+clear_trace
-- 
2.25.1

