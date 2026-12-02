Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248329;
	b=fqtdyENJ7eER9j4pvCRGSxQgklCvBIL3A1Pu1y0o7RbWW5HLRu0AYxmjOzjWP+9IPCNc
	 tmGC+UE5HyS7t697yhUWCNLuVtO01y6TSHvLn+6mhN3mntEI+Y6KBLrF5PHuiLNKFCMSX
	 nCtTj82+uMbFNL7e7vEUje742Mh7a6hMwvqgpaJF+3Qgbem2G16CE23zSiDpl+EheEmbz
	 R7CF9LE5egAmKYqUByBD/piH7cTebTRsXJezrdG75E2B9tJueokm5Be5/CAWWxYLb4P+p
	 X4LTyP5Eor5q/elepwB8w07khkJDxurrQ3HTCBz11GnSf3DMVvJxdKzFdUS1sjs3fWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248329;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AencaIw5ajhadoxVpHT4hWzJDjsKWelVYcdsCr/j8kI=;
	b=l07C566qwHrrGo2PL89VurgIddfVIHP7aDEi24WH1KZ8+v6OQkl81lps6cBcOwF+UXoE
	 /ytFpGxpdzQsYtgOsQM5JvMuojKSzv1fEY9QbCzW0J19lLzEmYvOK8gDg0B17884xGLbe
	 dqnIBteYc0zgZx/X67qzUL28Z/5GH3SAekfY1XUwt8B03NO08fn3U3aAjNpgNqEdjMyPk
	 Ury8329WbHlagffIXYpQng7BTE+IQV1pTdQzm/cSeJPGpYC169RZJU8UzTovql+DPjqs0
	 SmneHgUB1fv8EG752X2y6F/IiVp5zoyEhNyAqRxkwuPVE64i5BGoh7k/bVyhiFYc+NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kESO6+kw;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A608606A684;
	Wed,  2 Dec 2026 21:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A608606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kESO6+kw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796248329; x=1827784329;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=AencaIw5ajhadoxVpHT4hWzJDjsKWelVYcdsCr/j8kI=;
  b=kESO6+kw3rg5V9PzC8cWUPOEq3sjIwIAxlFP5FC7JW6WPVyPHKyHs6jw
   NSnBXYGILD1Qc64Nd7vZsAN+Olvycc31chIu6EqsvnN3CBV0ZoG+KX926
   1oRgf05EsNoA8PF9wMV5p1m7fkzd2gMsxUUusHejLmR+8MjNVJOAk5AHY
   FNaXK1OBbW707UVErk6Ja6XzGv+kGcHCdqkNQCiYegkFJ96Xg7avasq93
   Zy4fC5IUKVPRjyECeCVUEYDfZDYuHNZygVWbe8l/uQfu3Kd434s+Li3V9
   khI6dP6kOfngDult4l0so3Zh3KR24cEXb77MFkFaSIHg1Gdmt67qgTx+w
   w==;
X-CSE-ConnectionGUID: f1AGcwEaRdKQwZzDZxVWCw==
X-CSE-MsgGUID: AG9PhLqASqi27hNb7ebo3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5075568"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5075568"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:52:09 -0800
X-CSE-ConnectionGUID: d4xq4+cORza1gpJV9bM7qg==
X-CSE-MsgGUID: vQ4dncYZSP21ypRMwEMwjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13449945"
Received: from chang-linux-3.sc.intel.com (HELO chang-linux-3) ([172.25.66.174])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 13:52:09 -0800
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
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org
Subject: [PATCH v2 6/6] selftests/mm: Add PKRU coredump test
Date: Wed,  2 Dec 2026 21:24:28 +0000
Message-ID: <20261202212428.1341014-7-chang.seok.bae@intel.com>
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

There is currently no test covering the coredump path for PKRU. Add one
by reusing the helpers from the x86 selftests.

Signed-off-by: Chang S. Bae <chang.seok.bae@intel.com>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: linux-mm@kvack.org
---
Adding memory management maintainers. Sorry for my missing on v1.

Note: The test fails right now. So the fix [*] should get in first.

[*] https://lore.kernel.org/lkml/20261015210545.48208-1-chang.seok.bae@intel.com/
---
 tools/testing/selftests/mm/Makefile           |  2 +-
 tools/testing/selftests/mm/pkey-x86.h         |  1 +
 .../selftests/mm/pkey_coredump_tests.c        | 86 +++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh     | 11 +++
 4 files changed, 99 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/mm/pkey_coredump_tests.c

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 0ea72e9979347..d687936c8144a 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -116,7 +116,7 @@ CAN_BUILD_X86_64 := $(shell ./../x86/check_cc.sh "$(CC)" ../x86/trivial_64bit_pr
 CAN_BUILD_WITH_NOPIE := $(shell ./../x86/check_cc.sh "$(CC)" ../x86/trivial_program.c -no-pie)
 
 VMTARGETS := protection_keys
-VMTARGETS += pkey_sighandler_tests
+VMTARGETS += pkey_sighandler_tests pkey_coredump_tests
 BINARIES_32 := $(VMTARGETS:%=%_32)
 BINARIES_64 := $(VMTARGETS:%=%_64)
 
diff --git a/tools/testing/selftests/mm/pkey-x86.h b/tools/testing/selftests/mm/pkey-x86.h
index f7ecd335df1e6..5b16e9ebcb2de 100644
--- a/tools/testing/selftests/mm/pkey-x86.h
+++ b/tools/testing/selftests/mm/pkey-x86.h
@@ -112,6 +112,7 @@ static inline u32 pkey_bit_position(int pkey)
 #define XSTATE_PKEY_BIT	(9)
 #define XSTATE_PKEY	0x200
 #define XSTATE_BV_OFFSET	512
+#define XSTATE_SW_BYTES_OFFSET	464
 
 static inline int pkey_reg_xstate_offset(void)
 {
diff --git a/tools/testing/selftests/mm/pkey_coredump_tests.c b/tools/testing/selftests/mm/pkey_coredump_tests.c
new file mode 100644
index 0000000000000..2143d2832f893
--- /dev/null
+++ b/tools/testing/selftests/mm/pkey_coredump_tests.c
@@ -0,0 +1,86 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <sys/wait.h>
+
+#include "pkey-helpers.h"
+
+#if defined(__i386__) || defined(__x86_64__)
+#include "../x86/coredump.h"
+
+static bool validate_corefile_pkru(u64 *xsave, u32 pkru)
+{
+	if (!(xsave[XSTATE_SW_BYTES_OFFSET / sizeof(u64)] & XSTATE_PKEY))
+		return false;
+
+	if (!(xsave[XSTATE_BV_OFFSET / sizeof(u64)] & XSTATE_PKEY))
+		return false;
+
+	if (*(u32 *)(xsave + pkey_reg_xstate_offset() / sizeof(u64)) != pkru)
+		return false;
+
+	return true;
+}
+
+static void test_x86_coredump(void)
+{
+	u64 *corefile_xsave;
+	u32 new_pkru;
+	pid_t child;
+	int status;
+
+	if (!coredump_prepare())
+		return;
+
+	new_pkru = ~__read_pkey_reg();
+	/* Clearing the low two bits keeps pkey0 accessible */
+	new_pkru &= ~3;
+
+	child = fork();
+	if (child < 0) {
+		coredump_exit_fail_msg("fork() failed.");
+	} else if (!child) {
+		if (chdir(core_dir)) {
+			printf("\tchdir() failed.\n");
+			_exit(1);
+		}
+		__write_pkey_reg(new_pkru);
+		coredump_trigger();
+		_exit(1);
+	}
+
+	if (waitpid(child, &status, 0) != child ||
+	    !WIFSIGNALED(status) || WTERMSIG(status) != SIGSEGV)
+		coredump_exit_fail_msg("child didn't SIGSEGV successfully.");
+
+	corefile_map(child);
+	corefile_xsave = (u64 *)retrieve_corefile_xbuf();
+
+	if (validate_corefile_pkru(corefile_xsave, new_pkru))
+		ksft_test_result_pass("PKRU was correctly core-dumped\n");
+	else
+		ksft_test_result_fail("PKRU was not correctly core-dumped\n");
+
+	coredump_cleanup();
+}
+#endif
+
+static void (*pkey_tests[])(void) = {
+#if defined(__i386__) || defined(__x86_64__)
+	test_x86_coredump,
+#endif
+};
+
+int main(int argc, char *argv[])
+{
+	ksft_print_header();
+
+	if (!is_pkeys_supported())
+		ksft_exit_skip("pkeys not supported\n");
+
+	ksft_set_plan(ARRAY_SIZE(pkey_tests));
+
+	for (test_nr = 0; test_nr < ARRAY_SIZE(pkey_tests); test_nr++)
+		(*pkey_tests[test_nr])();
+
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index a1b45a3dedaee..bf7c8aa0b0982 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -373,6 +373,17 @@ then
 	CATEGORY="pkey" run_test ./protection_keys_64
 fi
 
+# pkey_coredump tests
+if [ -x ./pkey_coredump_tests_32 ]
+then
+	CATEGORY="pkey" run_test ./pkey_coredump_tests_32
+fi
+
+if [ -x ./pkey_coredump_tests_64 ]
+then
+	CATEGORY="pkey" run_test ./pkey_coredump_tests_64
+fi
+
 CATEGORY="soft_dirty" run_test ./soft-dirty
 
 CATEGORY="pagemap" run_test ./pagemap_ioctl
-- 
2.53.0

