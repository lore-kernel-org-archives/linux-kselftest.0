Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798261038;
	b=N+mCRUgoqBrLG3J3yHscpD1NAYcqwnI8xOMMzT7Gu9RB4p9qhwcpUX4mjLRpw4GavEYO
	 /yrajHkgk4q38u14AFrw9n5TOXGUUIe3CSH7PxEOw0hHsc+CIn63+4aMe/3ah1PFcFzVq
	 n0ZC5og/L3DIND0GeQrrLjdbaJXIo3QStrictVg3PpjA9rQ3VfjSV3B1WF51cmQj0/Vwk
	 kmqTg6Rdx4DTgmKoj5T/lXkdhca779NhgdPE4IIrQi8LLZ31sc985tpntF4ATVVLEQ7Kn
	 Cjcg5/JGVmlFifJUOffSuH9YpiYf8crTdKbgDDLpDXpADMNVEQqizN51CzTGz4B0mMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6ciu9eZGyjpD1P9QLrU/KvvVJfJl2Mq0oRufHOCU2T4=;
	b=qxIq3PVxMwNgdDbkd0zFhrDziF4qCCCiEKIKqxazgIUTZtzrBqbUILaF7d55W/gEIFch
	 9kVZNuWCMw7jjmo3U/D9amEP20QbtDRxco2/dtAEtjJTGG+bMfKWlq4/ZBHendHArv8wJ
	 w9FE3KOE8SO7Y6gmZ1mlp2YjGm6a5KWZXrbz3QG2p3G0moLBsuqysHwHOXg4fCZ6qoq4m
	 wF43nMpM1r07G7d/yI2QaaoeLdlkZJLRymwJwayUNPyjazI3zzdHO2UgAQn7GVIuDpL6W
	 5zZ4rsrFEaqzC0tQpQKPqbpXCISPqI3NpXpzqLHwzvfmfG35e4M2nXTk7PtOplJ84qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zE6wKmT2;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2830A606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 04:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2830A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zE6wKmT2
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so4670251eec.1
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 20:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798261036; x=1798865836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ciu9eZGyjpD1P9QLrU/KvvVJfJl2Mq0oRufHOCU2T4=;
        b=zE6wKmT21P2GPbsakF5/KiVWIZEvlJgWxMvia3zPPkPmk1GxcGlCz16NzgodMYxGxt
         /KVa8ja4UxbF7t900h0BM38jMy2iA1f1v0acYouuie2enftGLEF69zNO5Zkdbfl1L+L0
         ZIWFScdSSLRb5ayXLhePiyME44DfyX7iK332umLhVUR2fBJpKNC+u0x9KPq5AOAhjGO1
         sxah0P/SfB1ulP3TDKrbMu3Oe1m+iPhApInOK8RL/NESi0pcICLW4QSSHAI6VFa9KmML
         cBbyn93H1UEXZToTOzlzxnxMH9IFOc6g3CxdcTTqJVLqeiL65G3FpjX/MYF2Q6K7eOyk
         yhZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798261036; x=1798865836;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ciu9eZGyjpD1P9QLrU/KvvVJfJl2Mq0oRufHOCU2T4=;
        b=JTLjyfJ2TPykGyspOC6UO4bX/K7XMJm7s92p+0GduoEqTQHZVMijK8lH74fcZjjDGV
         Gvaf6ugHyaIqRMecO4FgGHzPRfKyaIjil8dgBMth1gQZWh72pSVv8s0p0t5N7f1TXski
         N9hoSHEtVyFjUfy3A3rLkXuhAfwmQPYB4TYv5tVktuDnyPflvOpO8fHAsNSpifLal5Bz
         NtKDfzGL+alFA2OkDnXYbVDbZW6/HJAcolOasHmonyNQfbUfLm6b637GeAjntLoJwO7i
         JJTTKbhkxSVdMTXQb1vkTPeTQRqjWr/Ovyef/PwkGeREU8h3nR/2wrvvTDeTBOPUWij0
         8U9Q==
X-Gm-Message-State: AB4q+uHhGmWqAd/G05Dg7yxkNifJXxlsIyzeJWDZo9HNo8s3ktoIAWA2
	iKDVXXD0yMoGQzzY9F+L75EA7OHHgPVsCGi17yYiCGElSRLESahN5gczdXFMnU7up3XjUQ==
X-Gm-Gg: AZFdTZdaSNfVTBcdEvMCTPNypGIwyuVv3Bi7ztlZN9h4TOI9ObvOSgukP0xtqMZDMjw
	aI+2Jq4WhPJbZh2FDG5K0s0HesGhzRJjdSwFTaI75IYclq/9DiAihYCik9sCkwKBlkeD9Y+jymH
	gNya4Kh9SAfomvEubbU6UVBYOp5GHmZUblYMtZ9G7bg855QbemoKU30sjBvLE3wydHi/GneAW7A
	sDRuuOSFCRk9aFXSZOvk/7MSSuVcnVausWP+6HMvzoRZrFUblZazsnqWxql95M0V6C8pD6gB5bm
	D3fOq/HjxI0PPVZlwdDIsUJaOjHJ0kySxA8EcchtMbACiY1zKzuw6VqKXRXlvvRDgLqWed2SS+R
	TG9yj2e2fTBR4Y306wEazbTa1OqIRZtT6jC8pVF2Qd99Xxx84cPtXlkJ/lhKIKkYhpfPaDl9F6Z
	HySfEALqCCzD/bBYy3qv1kT4Q+he0yM50orckEaJT7xSkqULWe1iFR4LhS4KY0YQ3BdYjf2FZCj
	i8xTqFlPoTG5cQUMUqqMCVaEQYL4eyIGJYR73hOdcLGtf6VdZvhrQm8qar2lxDxkqkCE7NUH4nQ
	j3/7ZNJyDMr8qlokJAcjcnWfC6MlW5pwAI054ak+HRMpWd+2tbsxQlqaxnTqrjt2k7+pLwlf76X
	VDvwtzswcRNA=
X-Received: by 2002:a05:7300:d0c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38b181e7639mr19188782eec.4.1798261036003;
        Fri, 25 Dec 2026 20:57:16 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm30112020eec.28.2026.12.25.20.57.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:57:15 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linux-kselftest@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	shuah@kernel.org,
	miklos@szeredi.hu,
	amir73il@gmail.com
Cc: brauner@kernel.org
Subject: [PATCH] selftests/ovl: check child exit status in override_creds tests
Date: Sat, 26 Dec 2026 04:57:12 +0000
Message-ID: <20261226045712.123592-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The override_creds tests run fsconfig() in child processes. Passing
NULL for the siginfo argument to waitid() discards the exit status,
so the parent can report success even if a child exits with
EXIT_FAILURE.

For example, replacing "nooverride_creds" with an invalid option in
set_override_creds makes the child log "sys_fsconfig should have
succeeded", but the test still passes.

Use wait_for_pid() as in set_override_creds_invalid to require each
child to exit normally with status zero before creating the overlay.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 96f09432596a ("selftests/ovl: add first selftest for "override_creds"")
Fixes: a1579f6bf657 ("selftests/ovl: add third selftest for "override_creds"")
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested set_layers_via_fds under x86-64 QEMU on mainline (19ccdec18fd3,
7/7) and linux-next (742bc5bf1c12, 8/8). With "nooverride_creds"
changed to "nooverride_creds_invalid" locally, set_override_creds
passed before this change and failed afterwards on both kernels.

This patch is based on mainline. The new set_override_creds_unmapped_ids
test in ovl-fixes has the same waitid() call. I can include that case
if you prefer a patch based on ovl-fixes.

 .../selftests/filesystems/overlayfs/set_layers_via_fds.c  | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/filesystems/overlayfs/set_layers_via_fds.c b/tools/testing/selftests/filesystems/overlayfs/set_layers_via_fds.c
index 83bbacb25..d58a8b140 100644
--- a/tools/testing/selftests/filesystems/overlayfs/set_layers_via_fds.c
+++ b/tools/testing/selftests/filesystems/overlayfs/set_layers_via_fds.c
@@ -288,7 +288,7 @@ TEST_F(set_layers_via_fds, set_override_creds)
 
 		_exit(EXIT_SUCCESS);
 	}
-	ASSERT_GE(sys_waitid(P_PID, pid, NULL, WEXITED), 0);
+	ASSERT_EQ(wait_for_pid(pid), 0);
 	ASSERT_GE(close(pidfd), 0);
 
 	pid = create_child(&pidfd, 0);
@@ -301,7 +301,7 @@ TEST_F(set_layers_via_fds, set_override_creds)
 
 		_exit(EXIT_SUCCESS);
 	}
-	ASSERT_GE(sys_waitid(P_PID, pid, NULL, WEXITED), 0);
+	ASSERT_EQ(wait_for_pid(pid), 0);
 	ASSERT_GE(close(pidfd), 0);
 
 	pid = create_child(&pidfd, 0);
@@ -314,7 +314,7 @@ TEST_F(set_layers_via_fds, set_override_creds)
 
 		_exit(EXIT_SUCCESS);
 	}
-	ASSERT_GE(sys_waitid(P_PID, pid, NULL, WEXITED), 0);
+	ASSERT_EQ(wait_for_pid(pid), 0);
 	ASSERT_GE(close(pidfd), 0);
 
 	ASSERT_EQ(sys_fsconfig(fd_context, FSCONFIG_CMD_CREATE, NULL, NULL, 0), 0);
@@ -510,7 +510,7 @@ TEST_F(set_layers_via_fds, set_override_creds_nomknod)
 
 		_exit(EXIT_SUCCESS);
 	}
-	ASSERT_EQ(sys_waitid(P_PID, pid, NULL, WEXITED), 0);
+	ASSERT_EQ(wait_for_pid(pid), 0);
 	ASSERT_GE(close(pidfd), 0);
 
 	ASSERT_EQ(sys_fsconfig(fd_context, FSCONFIG_CMD_CREATE, NULL, NULL, 0), 0);
-- 
2.47.3

