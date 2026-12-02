Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248324;
	b=1Uo9BbPmiM77TRXbn/H5uHrpkA9sST7iw4ZFkhmC+VRx+y8CgMCdZFmhYoDl8xP850JT
	 d+0aJ0ZrVDq7hasdG9ISke0kG/Ys0wtZw+HUdDLZjcJtNv3HJankVXmM0rPpEuH9hsw3i
	 YkwYxGxgB2COwvfCqe5SK8w+W4DiiNvqD2pcBTuMImgackqHqx0pzL9URO8gOadbHC2Mm
	 hE3EMu8VjyXyCt/ncY4bDl12ly025WnFCB1oqUkseqt8ma/XNE5zOq/ymsV9GxPh7QEmW
	 sKGcMwT6AcHm+fc/NNyFBaxjbBD7pkOYkIjXPTUPoRcENuEHSd+BdZBEfZ2X9Myczlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248324;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q5xEYZuJJfFEMFcWZEKIvwj5BDhY0iEovC2vFazw4OA=;
	b=4CsxAEIqWp3T47j2GM5bVIcDfGyu1laFdm2ioHWmVDabWNBp/Myljq9ZWiCyyoI8nnx5
	 YlSWNyciJ/diVHz1emcVcC8hTF6ox6hU6tUk4FsQRbdz/YzvJdYwdwIBBXz269ONFBuCo
	 S+80v47G5g+f99pPnpR0vnCpEV0uopzjf+oy/oALHQUT/rewXIDh1qxlQH2SJH3NpIuOp
	 4Om/8/8cjKCZ0aDlYBK44nP9EgBtZ3kjDnj5x+4blYBAkSDvO+bBQ63YnQwX+/T0n7Vvi
	 2OKP/ojCqEa/YIYcbrFVrIyBQg6bGavLcNu0wdJYLvwfXyUA/ClvZnXGz/ErJwmScOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P0YKPFEb;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EC2606A33D;
	Wed,  2 Dec 2026 21:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0EC2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P0YKPFEb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796248324; x=1827784324;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=q5xEYZuJJfFEMFcWZEKIvwj5BDhY0iEovC2vFazw4OA=;
  b=P0YKPFEbltet/SbNkBX5e1Qsxx2ShNAIzILsPsErxQ76MH+dL/opQLOn
   UaRoUkVGADAiiNwmTpuP0LVGEM3CHc5Q/c/DUirpFbZaDqifVoj9SfRVP
   W3uFM+imaOQRK1BR2cfGuPAB1bSJ27W/7u+A7FYq4Fk0/1v8ry1r+eXTa
   IUFIFP+stUlOZrVMBO3POQp3x+/ibn8dLZoLOEX667YgzZpT2W90Hj1DH
   fFZ9L3UDT/v3sX24L3d5TMCoZJTWJbBkkeVbqKB+Af0wunA2shRD2OvMM
   I90NjCoXZ08fpTiTtU3lm+I5MSt9kNd0liLrbESfZUcPH08B5uUV+KGJ0
   Q==;
X-CSE-ConnectionGUID: //QukUGYT/u1A1j4/3H58Q==
X-CSE-MsgGUID: QDQEAVndTfeK7PYXZ7lX5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5075544"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5075544"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:52:03 -0800
X-CSE-ConnectionGUID: jRjShUwfQe+hH0IVk9pOBA==
X-CSE-MsgGUID: M5+KYnyiQ0yCCzXgUHYYqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13449909"
Received: from chang-linux-3.sc.intel.com (HELO chang-linux-3) ([172.25.66.174])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 13:52:04 -0800
From: "Chang S. Bae" <chang.seok.bae@intel.com>
To: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: x86@kernel.org,
	tglx@linutronix.de,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	shuah@kernel.org,
	chang.seok.bae@intel.com
Subject: [PATCH v2 2/6] selftests/x86/xstate: Pre-allocate ptracee XSAVE buffer
Date: Wed,  2 Dec 2026 21:24:24 +0000
Message-ID: <20261202212428.1341014-3-chang.seok.bae@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202212428.1341014-1-chang.seok.bae@intel.com>
References: <20261202212428.1341014-1-chang.seok.bae@intel.com>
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

Currently, the ptrace test does not handle XSAVE buffer allocation
failures in the child process. But such a failure can lead to an
unexpected exit path, complicating error handling.

Instead, allocate the buffer in the parent process so that an error is
caught before forking the child.

Signed-off-by: Chang S. Bae <chang.seok.bae@intel.com>
---
 tools/testing/selftests/x86/xstate.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/x86/xstate.c b/tools/testing/selftests/x86/xstate.c
index a740b190b6712..35375057e1b44 100644
--- a/tools/testing/selftests/x86/xstate.c
+++ b/tools/testing/selftests/x86/xstate.c
@@ -236,6 +236,8 @@ static void test_context_switch(void)
 	free(finfo);
 }
 
+static struct xsave_buffer *stashed_xbuf;
+
 /*
  * Ptrace test for the ABI format as described in arch/x86/include/asm/user.h
  */
@@ -247,14 +249,8 @@ static void test_context_switch(void)
  */
 static inline void ptracee_touch_xstate(void)
 {
-	struct xsave_buffer *xbuf;
-
-	xbuf = alloc_xbuf();
-
-	load_rand_xstate(&xstate, xbuf);
-	load_init_xstate(&xstate, xbuf);
-
-	free(xbuf);
+	load_rand_xstate(&xstate, stashed_xbuf);
+	load_init_xstate(&xstate, stashed_xbuf);
 }
 
 static bool validate_ptracer_xstate(pid_t target, struct iovec iov,
@@ -335,6 +331,10 @@ static void test_ptrace(void)
 	pid_t child;
 	int status;
 
+	stashed_xbuf = alloc_xbuf();
+	if (!stashed_xbuf)
+		ksft_exit_fail_msg("unable to allocate XSAVE buffer\n");
+
 	child = fork();
 	if (child < 0) {
 		ksft_exit_fail_msg("fork() failed\n");
@@ -358,6 +358,8 @@ static void test_ptrace(void)
 	wait(&status);
 	if (!WIFEXITED(status) || WEXITSTATUS(status))
 		ksft_exit_fail_msg("ptracee exit error\n");
+
+	free(stashed_xbuf);
 }
 
 /*
@@ -391,8 +393,6 @@ static inline void sig_print_fail(char *msg)
 	sig_print(msg);
 }
 
-static struct xsave_buffer *stashed_xbuf;
-
 static void validate_sigfpstate(int sig, siginfo_t *si, void *ctx_void)
 {
 	ucontext_t *ctx = (ucontext_t *)ctx_void;
-- 
2.53.0

