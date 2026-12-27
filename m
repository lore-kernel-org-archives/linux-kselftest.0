Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798374315;
	b=dq3/u2jmkZhTVk9Wgnsz5e8j9wNbL79wM4PaXUxNVeATGtXnakLbCLdNaPNFCqnIEpZM
	 aHluOsJHWk9AwTmNCkH1csLY0McstYjVuBwIxOAuQGcMPodimPg6ny7Ke4IQyl45Yu50H
	 ErwjSkrEIHeNmCI4Ds+RiqrTTlofztsW8SKYee+EocAsrOdnpIvIvo1scYno90733nvun
	 ujKm5POXhqDtWic45TKswOkcxZYLnirBd6JHW9xTFTokdcfy7gemNUO5Yi6NcILPgONsH
	 m+hJm7+zhZkOguhdsYVXdaEVq2UvEbhNmTOfPwxxOYshDga0R4TW93anBSTdCVA2SGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374315;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8fQHBV/TZL2Emz89jqgZOZ5j8J9HR7UOeF66ErpoVvc=;
	b=vziznBv90LV6vVIPSjVYfraq1AlOWukwMRBpnhmTt5b1spyg3A5d8cT1iEWKFAUP1AIC
	 zHiGYuZCEouf70QQtJxUJ4uEo5zBZCf2l3XqxxNCOw1LdzQwDh2THww6HcZiKDvP3+Qtj
	 pO/yL7R8jms4tNuxovVEjT4sbX7eNeCYYd6B57dh64YmaIbUIx3joZqBTVGIh7+6HBMsG
	 7Zhny7xso0bNfnU4eHbea+hWhyUvEr7Mlo6RRJSujK/bL6vAR3CCA5tPEgX3zC+Lnd4Ik
	 iiNYiHy6A6YbwMnAVHXvn/7nxhh/07DPtI52zZkZOL0Vmo9L2uzJT0xjIJjZfNlO5sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oF90X2u0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F449606A31A;
	Sun, 27 Dec 2026 12:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oF90X2u0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798374315;
	b=QJpSzU24P6yAQzmzRvWV/XV+bd/9/Hwbi4+ICW+uKph5/dxXBB1DguGzF/7pW15B9eRO
	 MqQb7+1Xi975aJ5wfyaSuZivlHfkoCp7ZPSfBQJfkC9Ju9pP925ugd+yU5gUogdP5fesl
	 SvbTBrmI92/b+/lBvKvzaimCDvStrYqc0cSd5w0BSXqETrTZGtuIYPSM2dTPMUOwOWOzf
	 +Tp6aFcY8B+vp9r1QkHtX9ifWaI7qRZTAfGMTajlg2U/izLbLOKW9Ar5v5y03wAD/1t2x
	 qTpEZC0UK82LzW81S1KDKEoHtQvj1uew+Jo5LkphhBrBg147rmFTkrNjD4O2EnPOkwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798374315;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8fQHBV/TZL2Emz89jqgZOZ5j8J9HR7UOeF66ErpoVvc=;
	b=Qy5CUXIjsqrjCvSj/4CHv32XjYawF5IPygTy9EYSJffUbOmqW/o0StC1ia5uJoi3PpLC
	 CBM2+TZ1pAhVmyDyxhXOcAU6PXtlFk9AqF0MM2Fui7AKjakcN2F2ZXGvyku+ljdQ8XhXP
	 n6vPx392ywy8o2C2QoMEguMhDKOXPR4ScU+jC2QFFdKEViT30p3f2+c6xxZRvSmtrq65u
	 b/Vo/MDUMl9zhAh20n8HExh44/tFx7BprfwjBercNXKxo79kr2BUpNX+ONlpln401umq+
	 9uI9Q2P3OvmD73wKzx6GTkjwA1cC5tSE0iRQfSSmRzo567EfQq/7uPttLiGXRdkpYZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7FEFE1F000D9;
	Sun, 27 Dec 2026 12:25:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798374315;
	bh=8fQHBV/TZL2Emz89jqgZOZ5j8J9HR7UOeF66ErpoVvc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oF90X2u08Jkvrb2zKoMtpuL/vPvvbHeQP2g5FHlPSYkv3uRMPn1QEPJDkI4mFHy+7
	 6j+i92t6BZwdDz6xDebyRWSqZWui2qYfa7EP/TtuyAnCSSKyb0AUsBdVXHbUaO6/PD
	 y8a+NVKO9z0/O+a0Qwpkq74kBwvBHpTx+sfQAZoPKD3U/dynTLBG0ihxZw35xe8LF1
	 7EkdMr4uBgMZ8ZUBlgqqvzus51Pf5U/F4tcCK10gCnJnqF3nK9KBCljgYp6DSN6HvV
	 ESfGHKyRgoIwbdKr4L2+90GfAHyJha0hTs/f/Qze1OksX3Lcd3xvLderAaCyndqr4r
	 RxLyGu0dnxMug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0C46D5807E;
	Sun, 27 Dec 2026 12:25:14 +0000 (UTC)
From: Suchen Zhang via B4 Relay <devnull+suz62063.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 12:22:41 +0000
Subject: [PATCH v3] selftests/exec: report binfmt_script failures via exit
 status
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-binfmt-script-v3-1-2e07f5234586@gmail.com>
X-B4-Tracking: v=1; b=H4sIABADMWsC/x3MPQ6DMAxA4asgz7VEw08lrlJ1cBIHPDQgG6FKE
 XdvYPyG9woYq7DB1BRQPsRkzRXdo4GwUJ4ZJVaDa934dG5ELzl9d7Sgsu04pEi9jx2FVwu12ZS
 T/O7f+1PtyRi9Ug7LdbkI5/kHSKGwiHYAAAA=
X-Change-ID: 20261226-binfmt-script-5fda4bd3ac70
To: Kees Cook <kees@kernel.org>
Cc: linux-kselftest@vger.kernel.org, Shuah Khan <shuah@kernel.org>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798374160; l=2718;
 i=suz62063@gmail.com; s=binfmt202612; h=from:subject:message-id;
 bh=sZKYN/Qrfgk55baB/R2K9EB78fdLObHM3ENOnD/BIHc=;
 b=LRMGYnavkX27H5CX3pT2eVy0c52nzRZmiVGp/6Dr7GdbdLYtdw6hlGXOOtZGVRI3nS9BB8bXr
 3txsLMLZjo5BOis08YZUbVlu437FOPIQPQJtxfPRyotvibWPgNESFFc
X-Developer-Key: i=suz62063@gmail.com; a=ed25519;
 pk=ojdwYkZb/Z38pvHVQNMNOqrNwRS6tTkUt4G+TsKT8cM=
X-Endpoint-Received: by B4 Relay for suz62063@gmail.com/binfmt202612 with
 auth_id=2007
X-Original-From: Suchen Zhang <suz62063@gmail.com>
Reply-To: suz62063@gmail.com
Content-Transfer-Encoding: 7bit

From: Suchen Zhang <suz62063@gmail.com>

binfmt_script.py prints a TAP plan, per-case results and a "# Totals"
line, but it always exits with status 0. The kselftest runner decides
pass or fail from the exit status, so a failing case is reported as
"ok" for the whole binfmt_script.py test.

The failure counter is also assigned rather than incremented, so the
"# Totals" line reports at most one failure no matter how many cases
fail.

Increment fail_num on every failing case and exit with status 1 when
any case failed.

Fixes: 99f5819bee67 ("selftests/exec: binfmt_script: Add the overall result line according to TAP")
Signed-off-by: Suchen Zhang <suz62063@gmail.com>
---
Changes in v3:
- Fix email line wrapping that prevented v2 from applying.
- No code changes from v2.
- Ran binfmt_script.py on Alpine Linux 6.12.115-0-virt (x86_64):
  all 27 cases passed, exit status 0. With two simulated failures,
  the script reported two failures and exited with status 1.
- v2: https://lore.kernel.org/all/CA+DUw0x7e99E6G4qF4gM5dPRGNz0Ufm5Pnn+bdSp5nj9qjn6QA@mail.gmail.com/

- Assisted-by: OpenAI Codex (GPT-6, exact build unknown)
  Prepared the message and verified the patch.
---
 tools/testing/selftests/exec/binfmt_script.py | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/exec/binfmt_script.py b/tools/testing/selftests/exec/binfmt_script.py
index 2c575a2c0eab4124ba5d508bd7a132d7fc39d5e9..93e4e8b3f184edbba899d3bd959fa1a0f26b52b9 100755
--- a/tools/testing/selftests/exec/binfmt_script.py
+++ b/tools/testing/selftests/exec/binfmt_script.py
@@ -86,12 +86,12 @@ def test(name, size, good=True, leading="", root="./", target="/perl",
         else:
             print("not ok %d - binfmt_script %s succeeded when it should have failed"
                   % (test_num, name))
-            fail_num = 1
+            fail_num += 1
     else:
         if good:
             print("not ok %d - binfmt_script %s failed when it should have succeeded (rc:%d)"
                   % (test_num, name, proc.returncode))
-            fail_num = 1
+            fail_num += 1
         else:
             print("ok %d - binfmt_script %s (correctly failed bad exec)"
                   % (test_num, name))
@@ -177,3 +177,5 @@ print("# Totals: pass:%d fail:%d xfail:0 xpass:0 skip:0 error:0" % (pass_num, fa
 if test_num != tests:
     raise ValueError("fewer binfmt_script tests than expected! (ran %d, expected %d"
                      % (test_num, tests))
+
+raise SystemExit(1 if fail_num else 0)

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261226-binfmt-script-5fda4bd3ac70

Best regards,
-- 
Suchen Zhang <suz62063@gmail.com>


