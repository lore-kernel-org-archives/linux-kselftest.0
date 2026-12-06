Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796561173;
	b=1Cp4TlrUkDO7g8/QvQSVZ/cI52zeNcEZk85f+VCO0adztmePQ7RUTgS6E7HauFtliw3M
	 7mWkYNaRMFp3kj6qBEqQxsIUbumVsIr2y7GyMtPmAckRSrSKri40F/2WJk7s3klQ+rSh4
	 6nHdf9Xwkoz0OzpqxyOrb1HW3h0T6oTqFzpw2aYhNS6mez8QjFUciAu8hoZK/unGyBGTS
	 uSO4kUHZawC8NyTt7opTTNu4452lDGgkQCPb3Z0khWUd1wOanfmgW78/pow2N21gcIhw3
	 +sihlk4LjZs1BcUfZJxq2uX3PR7NzlAf9Vr5Dl9aTdgEKDTTnpHejFR5boJ5zlFCnwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561173;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=YRxMUPmnNV9/lDk82uV5RaaDwxwFEEeVsI++33kf9vg=;
	b=aMFCE3o878h4gHpTyQzwWVrebBImXKua5FkLNf0ERgWZ7nXZXWjKLhpk9LUeZ7k72A0P
	 yMDkSOo/G9bcL8gih4yumoJBzn60eBSH90OaPYH5c9dCE+OQ10dF57ahV9paGCsLekgYi
	 CPaEpFhyZod46z5AwU5U7qgDAEzIBrfWkqBCQXFEiizjudJo+4KMipcsKXTfw1oAEfqm9
	 NVW249pmoVXXr47WD3woIZG0rgVQ1yEyNKBVqP1lwa9xnw7eFmqFrCUphZu8GYJM6PKID
	 sAOmzLhDhQR7JvUD5qw8YZlNiDkXqWlWQaJOibthLz8pj7ZaBP3HYPdlCivGiEFxh4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="crX/L6wj";
	arc=none smtp.remote-ip=95.215.58.149
Received: from mta1.migadu.com (out-149.mta1.migadu.com [95.215.58.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E50A606A31F
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 12:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E50A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=crX/L6wj
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=p36zpBT5zt7qnbOYHunNicscc7okBisKvlvADLXI22k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796561170; v=1; x=1797165970;
 b=crX/L6wjKIHCiXIJ2yzcXeD8kbI7/x8Pad8nv+5T9Un6oBqnfb1fS5G0iBt+EmPPu3EUQ/D/
 f9biWPElUJZIHLkP9Ew736lR9NMpZ1FBdXRZuEsmYtb5tBMJoV8mak8i2mB0yury4NENssyGkA1
 X2IHwktoFXeX5Tyn7si2w2WA=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aa0171c6f518511a;
	Sun, 06 Dec 2026 12:46:10 +0000
X-Mizu-Trace-ID: aa0171c6f518511a
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 06 Dec 2026 07:46:01 -0500
Subject: [PATCH] selftests/sched: skip cs_prctl_test without core
 scheduling support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-fix-selftests-sched-cs-prctl-skip-v1-1-b8bf6e7cd711@linux.dev>
X-B4-Tracking: v=1; b=H4sIAAhZFWsC/x2NQQqEQAwEvyI5GxiHxYNfWTxoJq5BcYfpQQTx7
 xv2WNDVdRO0mIKG5qaip8G+h0PXNiTrdHyULTlTDLHvYuh5sYuh+1IVFQxZNbGAc5G6MzbLLGE
 OPp3mJC/yn1zUpX/jPT7PD/ROW3lzAAAA
To: Shuah Khan <shuah@kernel.org>, Peter Zijlstra <peterz@infradead.org>
Cc: Chris Hyser <chris.hyser@oracle.com>, 
 Sinadin Shan <sinadin.shan@oracle.com>, Yifei Liu <yifei.l.liu@oracle.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

PR_SCHED_CORE fails with ENODEV when SMT is not active, and with EINVAL
when the kernel is built without CONFIG_SCHED_CORE. In both cases core
scheduling cannot be tested.

cs_prctl_test does not check for either and runs anyway, so it reports a
failure on any machine without SMT or with such a kernel:

  Not a core sched system
  tid=2445, / tgid=2445 / pgid=2445: ffffffffffffffff
  ...
  (283) FAILED: get_cs_cookie(0) == 0
  ...
  (cs_prctl_test.c:287) - core_sched create failed -- PGID: Invalid argument

Read the cookie of the test itself before anything else and exit with
KSFT_SKIP on ENODEV or EINVAL, saying which one applies. Any other error
still fails the test.

Fixes: 9f26990074931 ("kselftest: Add test for core sched prctl interface")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
Sinadin Shan [1] and Yifei Liu [2] posted fixes for this before, and
neither was merged. [2] returns 1 after reporting the skip, so the
runner still counts a failure, and it does not cover kernels without
CONFIG_SCHED_CORE. [1] probes with pid_max + 1 and treats any error but
ESRCH as unsupported. This one reads the test's own cookie and skips
only on ENODEV or EINVAL.

[1] https://lore.kernel.org/r/20250225200910.260569-3-sinadin.shan@oracle.com
[2] https://lore.kernel.org/r/20251120230235.2857291-1-yifei.l.liu@oracle.com
---
 tools/testing/selftests/sched/cs_prctl_test.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/tools/testing/selftests/sched/cs_prctl_test.c b/tools/testing/selftests/sched/cs_prctl_test.c
index 52d97fae4dbd8..727cbe0459816 100644
--- a/tools/testing/selftests/sched/cs_prctl_test.c
+++ b/tools/testing/selftests/sched/cs_prctl_test.c
@@ -20,6 +20,7 @@
  */
 
 #define _GNU_SOURCE
+#include <linux/types.h>
 #include <sys/eventfd.h>
 #include <sys/wait.h>
 #include <sys/types.h>
@@ -32,6 +33,8 @@
 #include <stdlib.h>
 #include <string.h>
 
+#include "../kselftest.h"
+
 #if __GLIBC_PREREQ(2, 30) == 0
 #include <sys/syscall.h>
 static pid_t gettid(void)
@@ -109,6 +112,24 @@ static void handle_usage(int rc, char *msg)
 	exit(rc);
 }
 
+/* Skip unless this kernel can do core scheduling on this machine */
+static void check_core_sched(void)
+{
+	/* Keep it aligned or PR_SCHED_CORE_GET fails with EINVAL */
+	__aligned_u64 cookie;
+
+	if (!prctl(PR_SCHED_CORE, PR_SCHED_CORE_GET, 0, PIDTYPE_PID,
+		   (unsigned long)&cookie))
+		return;
+
+	if (errno == ENODEV)
+		ksft_exit_skip("core scheduling needs SMT, which is not active\n");
+	if (errno == EINVAL)
+		ksft_exit_skip("core scheduling is not supported (CONFIG_SCHED_CORE)\n");
+
+	handle_error("core_sched get failed");
+}
+
 static unsigned long get_cs_cookie(int pid)
 {
 	unsigned long long cookie;
@@ -270,6 +291,8 @@ int main(int argc, char *argv[])
 	if (keypress)
 		delay = -1;
 
+	check_core_sched();
+
 	srand(time(NULL));
 
 	/* put into separate process group */

---
base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
change-id: 20261206-fix-selftests-sched-cs-prctl-skip-c0b0120abdc4

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

