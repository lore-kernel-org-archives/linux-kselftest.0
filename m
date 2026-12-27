Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390887;
	b=kmZ+b5bCTEUd3JivEEYKv1/Rtf5fUEGqDskvidEfyKi6JV8E790UqfeZR6/rTVrBjZvX
	 FfDsYORq5EJlfsLCW7sKlxG6iLa6tBFQGZTrfYCOPMRh6GM90PpU/r9N3pbw9yPwdIDRG
	 eK0o0MfAbef3tJrLJIJV8HC6s3pr6mh3qxlR8KvCzhmAtgiN1W7Jrvxr3rfmIla4oSNT4
	 LcUaPpMgZCPi6XnVK2o/pky6QPOKrMpMJux8M4SJ9dgASrwIIN20t0hxgSKWQ4KdSyG6e
	 BsozpjH+lVxJqnDLaK9MTi+f3PQpo4w3msR4CpIb7da/cJnKDEAMpX9/sA4IoqFvknA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6UDA50gvdkTR2J+9Wbm8HmP/ZuUz+3ZwZKbqIQ1fmlE=;
	b=lO8krWPmk03C3iyNbAxtw9nWhNgHFxo++AaaMj0cRJIpGv2mY6dABQtWKfYLOlGHT+MG
	 DF3UX1C7JHyhw0cNU+yQ/mqxv1HOZcpsKSzXCWOsYYrjoi59uCs4WNoFcq1modpu61VaU
	 Fz1Zr7CUK+dfRY1AmOh++Bc31Xqp18yNw2QHX3MOJ7CDiQIP3+hH63oFnNF4E9cvWEFvq
	 l9TOR9ktuC5ChA3w5aRPIBxABYZROFjsB3yTiX4XJJBHRtkK3snePebiqwYYwKLmckxa7
	 D4LzfWnrUMOx1DQROAB0L1ZNkCRbbO2GSNLY/4dwbHMpo6uK9ObM9Yir5X3pftoupcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoL7vGFc;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF47606A324
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 17:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF47606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoL7vGFc
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so4173058a12.0
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 09:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390887; x=1798995687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6UDA50gvdkTR2J+9Wbm8HmP/ZuUz+3ZwZKbqIQ1fmlE=;
        b=qoL7vGFcfm9F1S006LIdeY9SLGd84U4OJOEsl7C8/SZyrQTg5pkMHDpziYf9C2Qqw0
         06BNI6XCvgLSlNBI25NMN1sf1jZ7nqngTYNXn233d4jctohpTmywXvC0OyXnT+XEHmQs
         0nqsfyu/6dA21Lb4KmDfcN8Ss5SY+YOaYOfOPQDqMB6YzhQf6bejJiqXsw4O5fMJaCd3
         oHd2l0/UV3VstA6qntJMwLM+4Mt75mYuEWo3SL9ocNjDe3NRwYcUQGKLFtfKNtRWADOQ
         vEPnFqUDdUG0YgPdwrhD+qnJV11WIWLneylj1NozCNgoPJD12r29otBC19YYNafoM8au
         bbhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390887; x=1798995687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6UDA50gvdkTR2J+9Wbm8HmP/ZuUz+3ZwZKbqIQ1fmlE=;
        b=svF85Ap2eHnfhyahZRdAffyZplcqAVW3dcGekccVGFcHSnwVggPS1UavXzcZMwJ/NB
         F0PvzI2xtf3tBkGwaIlhsVwH0YeBhh3Syd2/tdb2dV9gQ3gVzQbrdxk4T2pD0JDybmdM
         vIE1df4VY2cEsKLOvNxETHxFnMYsHVUqkLjBTICQAYRK6LdVHSVZw4fTGAXkE7dHxjXr
         RfumGgQ77jaUt2jsmsl29ZAetu36jWQEcT3FRP9uH//C32swu5XN+sJmD2WZOutWX7ky
         DBUM8wlqlCHLjWT41sOryoIfjYrTYPDwYqc4YlzfUE3ugZp25SX+A635OK1TzwL/z7rX
         NYVg==
X-Forwarded-Encrypted: i=1; AL+hErFVZ7uOJnCkt2799vQCVLBmvQRNUDW3IfxDlEeEGkQMCzkYX5jTP+xp22WJxwPF3lb8qNXO30QGVnXWxA1SEec=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZfLX4NAItCnMd01HJmCfV2hUgIwWWdCygteePUjcqpX86MGe9
	33r9Y/LE9WAbufjiV7VWmR1OGf3/wDTbxWzL8tE+9n3TSfTmTl1f6Tc1rGX0jO/L
X-Gm-Gg: AZFdTZfaRcK1NbLQob+k4og+0mOAQYnTqEHfly5F95pB+Oq8/TlRiCg9X2g70jlwBxt
	PmG0WvZcWL71/CWEbY1NT3VX4KGoxOc0BrclzfIIKvr2U1zN9Y8K/lXWGhtvpb0rtt2svYPUN8R
	SuPsWVH2p2ph+Ye0qTUfcgJbmoX3PCRQp8WcxB2Z4Q0JHHJGbExSF5Dhj0/Gb/Wt3siu1YqR7jk
	YNb+GBOBaiyc04ZMpIGfSGOMMbnahoEqgU50e6sqRyM5dlinlr/wh9nWipYvHW5B7SzEJjvYCo1
	yLO6Qc8s2SuvI3zNzkOiFANpksgzwHNwBSZeXmhRamos2XunGn8aypohaaQllkDkW3sPIaQh3CA
	8oii/2MMMTw93r2UUjTa3HmO/LjHC/Jwmf1tdztcTK+rlKO+cmsI7jEpG3+/95Y+Zs2S2SXftp1
	x8f4CSoyK/noNNl6+W7ALrcoYl/0umReLTSVa9X3ix8T2vIWgl6gMNN6EWp2vtaB//b4+Rr3iRt
	6ggtniN5jYvfND0iy0h7gsh8cTqjDa3tv8MKm3q5vvwKOAmgeOZQVCnByj+hLeuCzP+lb8boAqB
	eCKgeepp+8oCnYwcU67uh3zCZZqIs5lyOmW+H5m9LUyyLz09d2kBKE1Q8QWmKnpbgw7I3qdlvnb
	4XR2oMIYHG1wfndXHvvIZhQpwtxJQxuRfHpeuTV+RU1n3AboduT7P8fl/Q5iWRbB0mg==
X-Received: by 2002:a17:90b:1c84:b0:3b9:edda:ebb7 with SMTP id 98e67ed59e1d1-3bbbaeb7b09mr15252286a91.7.1798390886589;
        Sun, 27 Dec 2026 09:01:26 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:25 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	shuah@kernel.org,
	frederic@kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 01/14] rcutorture: Wait for the QEMU exit status before clearing build.run
Date: Mon, 28 Dec 2026 01:00:54 +0800
Message-ID: <e94af7f8faa4b128742fa9f6e738163eecdcef3f.1798390398.git.kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798390398.git.kunwu.chan@gmail.com>
References: <cover.1798390398.git.kunwu.chan@gmail.com>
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

The monitor can see QEMU exit before the background shell writes
qemu-retval.  Removing build.run then lets recheck read an incomplete
result.

Once QEMU is gone, wait for the shell that records its exit status.
Skip the wait if QEMU survived a forced stop.

Fixes: b674100e630b ("torture: Use file-based protocol to mark batch's runs complete")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../selftests/rcutorture/bin/kvm-test-1-run-qemu.sh       | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-qemu.sh b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-qemu.sh
index 76f24cd5825b..b6e9dc3f24cd 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-qemu.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-qemu.sh
@@ -55,6 +55,7 @@ echo "NOTE: $QEMU either did not run or was interactive" > $resdir/console.log
 # Attempt to run qemu
 kstarttime=`gawk 'BEGIN { print systime() }' < /dev/null`
 ( . $T/qemu-cmd; wait `cat  $resdir/qemu-pid`; echo $? > $resdir/qemu-retval ) &
+qemu_waiter=$!
 commandcompleted=0
 if test -z "$TORTURE_KCONFIG_GDB_ARG"
 then
@@ -180,5 +181,12 @@ then
 	echo Unknown PID, cannot kill qemu command
 fi
 
+# A reaped QEMU can still have a pending status write. Avoid waiting
+# indefinitely if a forced stop left QEMU running.
+if test -n "$qemu_pid" && ! kill -0 "$qemu_pid" 2>/dev/null
+then
+	wait "$qemu_waiter"
+fi
+
 # Tell the script that this run is done.
 rm -f $resdir/build.run
-- 
2.43.0

