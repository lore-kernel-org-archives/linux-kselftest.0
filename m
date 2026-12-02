Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248322;
	b=emQTfpn/oM6wCr98GwDElehWEU8Hqk/Nz4cgL6PFwarGdkJBS2bXsOB3+t1K77HjH7qU
	 bazJT8StkUy89RUz0inqVYdeBL3MieZyaTcCdZOjVLpNJMu14MHViqimyqooK0UfiEvKJ
	 NNiNCVOpa6FRTZkax0Hhoh6F+27jsJAZgXZOmHRWJbdyj7ulYysuXro+TcwuG9wGYdXUj
	 vNucbgPaoi7KbFnAWys2tLp6PdqTZh3KpL7CgqVBtUWjpEa5xCHbJw4a71S4EdY6LXRX3
	 Ae1q1k0cVQPtE+9Yjw05TkkK9+ilDzFLRFuXmioN6UopkZL0WOHn7/1gfpEe1V0fwvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248322;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BtYkr3EnNBXeFs3MEcTpnBrAbkZqySgHhlygGq2nfYM=;
	b=XhO8be5UH91fEfJToSEADGfGpubw35szooDnXpj7HfGer6cHOHJUBq+Dik+HsKEWD+nT
	 c2BJ1hGKvQcE5kIfkXLOkKAv/xxCQNuxBCna1jEGtWXh8YUBY9HyRDsWuHLv6hbr3f7D5
	 YBPysJKLTA0cUWotWSW42b+/zyjhgEpyOdbsdBvX6YAe2mvqLMfd2WzkiaRXVN6CbMToA
	 EX//wI2KrWmOMBz88y1K+/BzASKkNBR+hZxiQFMgelqwTChI4RBMYTsE3uben+idHFX2H
	 czrJfkUpF5VFaCdnBPUnrA64aMJRaGHvf8ja3JfEPbYsfb/JRR6NUDmRgLU06SlfsKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DRlxpmgs;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6FC606A322;
	Wed,  2 Dec 2026 21:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F6FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DRlxpmgs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796248322; x=1827784322;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=BtYkr3EnNBXeFs3MEcTpnBrAbkZqySgHhlygGq2nfYM=;
  b=DRlxpmgs3yuVm3PSrz9Orlk7m8Pq3FZHWp+zaZ8g0Ca7k+gg5ejknqvA
   U7GPgl8g8TmOaQkBYopouR7a3G4Srh5+aRfAXmqQ2ZrHEYE0ZB5TKIaTJ
   mOSl48Ta4qDnG7fPoBqEO4yMOE6SL0kFLYX2KS5sfoMiG+J18hMZZ1zz7
   v3C47rmh08ctmjZjFkn8SZSwY7NY/eV+KTsJpneOa3BpIoimyDomJyktV
   eFEGWT7uZNbiI/gPHNOcAdTFUR8GLV4sSC2rT4Mpka8xfU0WL1tSIJjS0
   AFGciY5fvEJvoY6v2v+w5KrRscISuPVSKhr/8rXzvxKhTjq1eL1J+pAR/
   g==;
X-CSE-ConnectionGUID: ZX912bKQTu663av0Q5Dn0Q==
X-CSE-MsgGUID: UOYEzuAwR9GcHl1v9YSqtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5075532"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5075532"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:52:01 -0800
X-CSE-ConnectionGUID: pUuGRy+oQGKrkwlxlCtYMg==
X-CSE-MsgGUID: d2DR3fMxR96wWiG5YBt0DQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13449888"
Received: from chang-linux-3.sc.intel.com (HELO chang-linux-3) ([172.25.66.174])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 13:52:01 -0800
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
Subject: [PATCH v2 0/6] selftests/x86/xstate: more test cases for coredump and ptrace
Date: Wed,  2 Dec 2026 21:24:22 +0000
Message-ID: <20261202212428.1341014-1-chang.seok.bae@intel.com>
X-Mailer: git-send-email 2.53.0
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

Here is a respin for these changes:

 * Address the Sashiko feedback (patch1), and
 * Relax the excessive test case (patch3).

And the previous cover letter:

  The recent PKRU bugfix [1] has motivated to address the missing test
  coverage for the case.

  Since other XSTATE tests do not cover the coredump path either, ad x86
  tests with shareable helpers and then include the PKRU test by reusing
  them.

  While doing so, I also found a few missing ptrace cases and the gap
  of inefficient error tracking to those common tests. So the series
  ended up growing to address those things.

Thanks,
Chang

[1] https://lore.kernel.org/lkml/20261015210545.48208-1-chang.seok.bae@intel.com
[2] V1: https://lore.kernel.org/20261110031603.698635-1-chang.seok.bae@intel.com

Chang S. Bae (6):
  selftests/x86/xstate: Track testing status by kselftest API
  selftests/x86/xstate: Pre-allocate ptracee XSAVE buffer
  selftests/x86/xstate: Validate XSTATE_BV in ptrace test
  selftests/x86/xstate: Validate state reset in ptrace test
  selftests/x86/xstate: Add coredump test
  selftests/mm: Add PKRU coredump test

 tools/testing/selftests/mm/Makefile           |   2 +-
 tools/testing/selftests/mm/pkey-x86.h         |   1 +
 .../selftests/mm/pkey_coredump_tests.c        |  86 ++++++
 tools/testing/selftests/mm/run_vmtests.sh     |  11 +
 tools/testing/selftests/x86/amx.c             |  12 +-
 tools/testing/selftests/x86/apx.c             |   2 +-
 tools/testing/selftests/x86/avx.c             |  12 +-
 tools/testing/selftests/x86/coredump.h        | 223 ++++++++++++++
 tools/testing/selftests/x86/xstate.c          | 278 +++++++++++++++---
 tools/testing/selftests/x86/xstate.h          |  10 +-
 10 files changed, 574 insertions(+), 63 deletions(-)
 create mode 100644 tools/testing/selftests/mm/pkey_coredump_tests.c
 create mode 100644 tools/testing/selftests/x86/coredump.h


base-commit: 75b8262a97abcb972ef897dad5f94d425157b635
-- 
2.53.0

