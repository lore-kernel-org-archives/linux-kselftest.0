Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142023;
	b=03qql3RY2M+tk3NVZRsSz+KATA5nTochNbxwhqU0GA9/kdytf++07I8pHtCR47aafbJF
	 FzDeil1iBhsmvwKN96wZLqQFJm7uWeZ40oAWaXAUqJ23SrW6EfLhWEI7Zw4N3s0m10jbi
	 uC158xi52ZeiWLpn9+7M7Iv/G49h7l/1WuMlR6PczbhHQkOxzBCfLkIA0CR6SoZ93I6dc
	 LGT7EPXEd3cOczyStYQ6cPQufgl3UGrY6fSXjtFFDNAIW/VABWquDZteGJe//A5MMq5Fk
	 EEVZ4TiAhvv2NLbfLOmsaAPCu7217/aPj+DvL8PMoqjwjd2x4ZdxodFMlpvTnYrI1Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CzeOG8GiLKxECOjubtPnr8DGNCLNBbzWYMgsUScTYFI=;
	b=1Jum51VyYlUgY9n3xTFeGLIyBcgDC+2POiTGtpm8z0mrISubo9S3dnY3tdOykyL6jC0w
	 DnHdYVPUDVgAVXMSCPqNFrdLLgU6bdZfJg0RSXMCccoNrsDtjmksYm6z1lJKXwN9oj4xD
	 fcwwzBw69dmDmB0k/PU70eirbRqlNC/RNlv+nEUaOAkDKBXuv/QGZffjOU51NeH7N0mJS
	 yRUqHrbBfm+kaQS1QydYVpKzEofdJHpH5AgR2N2y158h00SJPz5cPSNn4D3+3GVKX//jK
	 URzoeVZ8a5nqh1LCbxTc/g6o5e8iT+RFOXESqZIS6iSUILueKIPj59qOFTz7cGOSTFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gp8Y4KLt;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB56860A6F7C
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB56860A6F7C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gp8Y4KLt
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38644aedba1so20185279eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142022; x=1796746822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzeOG8GiLKxECOjubtPnr8DGNCLNBbzWYMgsUScTYFI=;
        b=Gp8Y4KLtOnxEV9Rh4MGATYcdE3zC73u8vNtIDPXiA4uam7IPz43jdZl1SOcIIIeVxH
         BiI48eBQ8n/NCv1mT1rIjj+bKK9IqppYjAy4R1ras46t1keUaTMpS1j90BQso11A5jh6
         bk/sv3zZRZZQh/n2r6QM2SDpoMV8F44fpVuviuoaL5CpLxvp5rxcf7MBGlJTfwYQBMIL
         ktNtBWQmFOWc5BPk4cjRbx8qE5ESbwIsoQ/TvguwU8Tz0Wkkj3yhUq8uY90e7Kv9Z2Dq
         Q4b+Ou7Djrd7BLJZ/1t9vpwHeRoV2iDv3a73nEwLoG9WqMZembW4XYoEcAaw8LiFidKI
         ocmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142022; x=1796746822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CzeOG8GiLKxECOjubtPnr8DGNCLNBbzWYMgsUScTYFI=;
        b=CRZ3BoolSvj/CnAwbMhFh+JaSVytPFJJJCsSztkZKYjUSgp68v9E5529UX5QI4FcS5
         Ey0tEz8iG9FAuDJMnVsqblCvmqGE5UXaAoo3eeE2Rb8Whfg8G7jngm6nLhrWwT0rZfgN
         Pa8HEk7PsmShSofxDDzuZDSTXPX2NBUFdJBu2rPGDUNsiC7Nx5dDosHI2O1rSVAcAWR2
         wYc19A6cBZpctJxL+vs8usERWW37MyT46Phjtt6+Xa6C4Dxl5yaDCCo6YKcgZlxVgUZj
         X/maXvTRuRonoexQAgg2J8moaoR4A9prSkBaDZH/auQejgoCTL7TSDDBmA2zVa7zcgc7
         sW6A==
X-Forwarded-Encrypted: i=1; AL+hErExA/LWwe1iqrL7WHU+U0LRRnrhzr2Cq1vD8QZ8+Rog5/J4JNSiuz6s2xMB5U//zbMW6E2CEK+NyCyesYlpExk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bibq/hZRfciw8+300b3IzK59O2K06NqHqGWKea1z0O1n+sGCm
	aBN2UY1vk3tOknoJX+Q0k0/BI2+mAdIqzoKUASeIY0rXwuk4GlUbPtP+
X-Gm-Gg: AZFdTZeQQ/TMoAxeD7gNqM3Diu6GwEZukpj9BdLGFwjPdvD1YQlTxzSQzOugRfi9fGt
	G8ju03DZSaH5CMXHHDOQZDqLxZLbOzfvZrn3wjepeQzAzfKurIdb3KPgy2XGtV7tHgDrqBvEjlE
	1J6PCSKvfXLP8bmVipVMsURoBl/6T0t5JK4Z5fic+vGkfdaO5RPxyP7C+WOJP+WKmu6FX0sADnc
	2GVAel0hIN/GGAcV7rWJK7i4S2BgZbIyuX98jJrkMO5SjkHfa4TGlZY6tmnS/ikqIgtXA5wAR58
	zNJ/2cqrViVCPRSFbmaRJUdOBaE7Em9587A30PzR5pNJwmjSoTk0UBeH4L/0YRXpcQl4jfKFcJi
	099OZRb8HfJUNRpu4fepHkZnpu8Y+WlCB7HGHbWMCV6a9pMbYRG+clBFZ0ay/U6uo5NgBxr2gd6
	4Y0mecQKO4GzSi22icuqIf81xn1H2r/aCC2GsZhgXeEcKkfucFjv8aCMyJK+EDfAIu7acs3q7qe
	DEJ51uziZhLeaHPka8zXMcfvOLi6mGWar9mmTwy+/gNWLp/QcU6n6EmfjQxmRdS1JaAmTmS4naA
	J9QU3wbNiNM9KrnE7lwMTAHAdzGNvEW+uPiIuTIOXd//JM5F2Jsf/LiZWs4GxOhIc1oKyJvwa4O
	8UcUL4Qc=
X-Received: by 2002:a05:693c:62d4:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-386ad862c8emr26373790eec.13.1796142021371;
        Tue, 01 Dec 2026 08:20:21 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.20.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:20 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 15/17] rcutorture: Test NMI console-log boundaries
Date: Wed,  2 Dec 2026 00:18:13 +0800
Message-ID: <20261201161815.1637481-16-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

Verify that the checker requires one complete NMI coverage summary
before the matching successful test result.  Reject logs that report
dropped printk records or duplicate test results.  Accept a split
periodic histogram when the final summary and result are intact.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index 2a37d9a25747..c674ed2c4eaf 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -114,6 +114,57 @@ srcud-torture: NMI coverage: reads=$exact_count samples=$next_count too-old=0 ca
 srcud-torture:--- End of test: SUCCESS
 EOF
 
+check duplicate-test-result 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+srcud-torture:--- End of test: SUCCESS
+EOF
+check incomplete-run 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+EOF
+check failed-run 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: FAILURE
+EOF
+check missing-final-summary 1 both <<'EOF'
+srcud-torture: rtc: 1234 ver: 1 nmi-calls: 2 nmi-cbs: 2 nmi-reads: 3
+srcud-torture: NMI Reader Pipe: 2 1 0 0 0 0 0 0 0 0 0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check duplicate-final-summary 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check valid-summary-after-malformed-summary 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=broken samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check summary-after-success 1 both <<'EOF'
+srcud-torture:--- End of test: SUCCESS
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+EOF
+check different-flavor-success 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+rcu-torture:--- End of test: SUCCESS
+EOF
+check printk-records-dropped 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+** 3 printk messages dropped **
+srcud-torture:--- End of test: SUCCESS
+EOF
+check split-periodic-pipe 0 both < <(printf '%s %s\r\n' \
+	'[    5.000000][    T1]' \
+	'srcud-torture: rtc: 1234 ver: 1 nmi-calls: 2 nmi-cbs: 1 nmi-reads: 3' \
+	'[    5.000001][    T1]' 'srcud-torture: NMI Reader Pipe: 2 1 0 0 0' \
+	'[    5.000002][    C1]' 'other kernel message' \
+	'[    5.000003][    T1]' '0 0 0 0 0 0' \
+	'[    6.000000][    T1]' 'rcu_torture_cleanup: Invoking srcu_barrier().' \
+	'[    6.000001][    T1]' \
+	'srcud-torture: NMI coverage: reads=6 samples=6 too-old=0 calls=2 callbacks=2' \
+	'[    6.000002][    T1]' 'srcud-torture:--- End of test: SUCCESS: nreaders=4')
+
 if test "$nfailed" -ne 0
 then
 	exit 1
-- 
2.43.0

