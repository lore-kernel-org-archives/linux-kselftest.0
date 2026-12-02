Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248327;
	b=xfC8jgMUE7Z/l1C/HfpJnlu6HWOGlUlxVgvHay2bqfkBATdrMHU2q8Y856GZTEdK9UzO
	 3XhxX8J2zpaajNNscHYHwapwztWjV/075KgdhFOJaHm7GWyZdbVEFTfawq1gWRTodBHdg
	 XZ/pdTD9soURd1CZ3ZIximzE8Y2gfJp39JSI4YZoIq4GnP90X6gQpyaAavR7gvyUQSlu0
	 OicklMueFYuihzvot77bErCq1/3FRVt2AzN6uTdHzPx76VdSYJ4AxPM7LJaQY6jzU60Ma
	 l+YyIAcfwk/gchrErcdSAZwoTblp28BEuamRY4zYSPGfKDeYtaIcs+xmWOGo+HnyhFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248327;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ohyovWQW8xamdvz/ZAL2g6/Eq38Ri9fl9U90RSzbYgA=;
	b=mrvFF69Jb9auv3oASk8mWnENpLeDYgZjlKUCxyoHnsFmgmcV7mfle6laDux3m6OyPz4u
	 ohSXqOge/hjAsdaAunuL6Bb26PdyXUvHZEdwLOR47SeZKgmVD0q04EJWn9l/LGtAUlz2m
	 h8Pmgf0f3kFtCNTq/vZMsN889xkzyDgp532mDysfZ9I2WTO/5TIhFB4p2HPMVaiCZHlk4
	 1Lh6vtQsWSHrZyrisnd3+l50Q2Cotd5PRqoVHrXk9iG7sR4//8IWN64GhoD7qn05BDSNi
	 ef7LrY39Jby2ZDnAof0aqCTu3TNVDhsTf5GPwn6MDT8eEhI8A9GDVAulnhr8F4DUJ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gMYg7DLS;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82983606A683;
	Wed,  2 Dec 2026 21:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82983606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gMYg7DLS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796248327; x=1827784327;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ohyovWQW8xamdvz/ZAL2g6/Eq38Ri9fl9U90RSzbYgA=;
  b=gMYg7DLSFMUP52aGJEkDV/0UQyShiUqG+Yqc5lWzUwhk22DTQ/UyVdQx
   0ouvGBvIR2SaTYfQDKzEfJqfYUXQmqDKH0Yt7tqjb2PAlWMILVKJmUKHB
   M0FTk0K0nz8jaEUFubAdf6mPYXuZ+b7IoyHEYTmVam848YfLdvlSzmyRX
   UjPpkYrqZWj7qii+fjcFprcvXm9zdfH/SeXGAMTEgM2Y7kF3ZTv6Wmz4F
   BjY4U3oLra+cJqvMJXXsgGrhcqktpa31e83DPnPIUtbhHteh5YEiaA66U
   9yYgoND6buwhCPwiSWk1Znw85r5bi34GOuR11Zpd6C7YitlAU9jt/hd1N
   A==;
X-CSE-ConnectionGUID: o2Zej0l9QXKKzqKaMUU/MA==
X-CSE-MsgGUID: 7MvmPVp2REOJ+JnZ5VlwmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5075555"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5075555"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:52:06 -0800
X-CSE-ConnectionGUID: uPWRx04/QbWhQbqw750New==
X-CSE-MsgGUID: g7CCuRC7QfuefTcQT8YP3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13449929"
Received: from chang-linux-3.sc.intel.com (HELO chang-linux-3) ([172.25.66.174])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 13:52:06 -0800
From: "Chang S. Bae" <chang.seok.bae@intel.com>
To: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: x86@kernel.org,
	tglx@linutronix.de,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	shuah@kernel.org,
	chang.seok.bae@intel.com,
	Jim Mattson <jmattson@google.com>
Subject: [PATCH v2 4/6] selftests/x86/xstate: Validate state reset in ptrace test
Date: Wed,  2 Dec 2026 21:24:26 +0000
Message-ID: <20261202212428.1341014-5-chang.seok.bae@intel.com>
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

Clearing a feature bit in XSTATE_BV should cause the state component to
be initialized when the ptracer retrieves the state. Validate this
behavior.

Signed-off-by: Chang S. Bae <chang.seok.bae@intel.com>
Cc: Jim Mattson <jmattson@google.com>
---
V1 -> V2: Highlight subtleness with the init-tracking
---
 tools/testing/selftests/x86/xstate.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/x86/xstate.c b/tools/testing/selftests/x86/xstate.c
index 61cb3327fc4f4..e0a8c9550c729 100644
--- a/tools/testing/selftests/x86/xstate.c
+++ b/tools/testing/selftests/x86/xstate.c
@@ -335,6 +335,22 @@ static void ptracer_inject_xstate(pid_t target)
 	else
 		ksft_test_result_fail("%s for %s\n", __func__, xstate.name);
 
+	ksft_print_msg("[RUN]\t%s: reset xstate via ptrace().\n", xstate.name);
+
+	/* Reset the feature bit in XSTATE_BV only, expecting init-state back */
+	set_xstatebv(xbuf1, get_xstatebv(xbuf1) & ~xstate.mask);
+
+	/* Prepare reference data */
+	load_init_xstate(&xstate, xbuf2);
+	xsave(xbuf2, xstate.mask);
+	/* Not every XSAVE implementation resets XSTATE_BV when in init-state */
+	set_xstatebv(xbuf2, get_xstatebv(xbuf2) & ~xstate.mask);
+
+	if (validate_ptracer_xstate(target, iov, xbuf1, xbuf2))
+		ksft_test_result_pass("%s (reset) for %s\n", __func__, xstate.name);
+	else
+		ksft_test_result_fail("%s (reset) for %s\n", __func__, xstate.name);
+
 	free(xbuf1);
 	free(xbuf2);
 }
@@ -496,7 +512,7 @@ static struct test_info {
 	unsigned int nr;
 } tests[] = {
 	{ .nr = 1, .fn = test_context_switch, },
-	{ .nr = 1, .fn = test_ptrace, },
+	{ .nr = 2, .fn = test_ptrace, },
 	{ .nr = 2, .fn = test_signal, },
 };
 
-- 
2.53.0

