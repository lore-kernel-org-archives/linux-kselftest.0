Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454592;
	b=bGU2QiZuZ81mYgWrIcqNKR+gKk4JiVMpe2v0hlzWk82FRaJJfl+xG2EhnO+FIJa/ZyHp
	 xTSbCo19NsMmNbGPCHR8+K83JbKy+/P/MonJyl97MUVAZnCS25mPvTx37j0RaB3sHFqA0
	 mJMpBsb6Wcz2vCOpBPxX7wQcZKa06Vzp8akz6aT9Ji07HtBoAj66/Cfe1Oah9dlolbATu
	 TEAg30J3EYKiZ0j2gPFbvA2+ISH+oBDmCKPCmZd6j9xfx5DzGM4Tn7XGDo0P8+M+WTVwm
	 x94nk9AYLa1Gc6+AtNDrpIsh/2Vx78gQC7mFwLxPX2JnMwP2JsLdKJOIcJ3+l3rHq2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454592;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d0LrLXW8g5NItxgmrOH9b5a9Enu1iML8t1pohkYHB60=;
	b=WzGiFF3J8KGHqBYVY/SkheX2hrB+yVqOG1VwICcjsZyrJfXBh6PPSxVwjJcTnz1jlPmb
	 sbHUy92ZLjb3lo0wHmFsiZr7aROj1mzcLc2b1DeGvU0A9JQJue8CrkARv9WKtygGdE99D
	 g2a1shHv5Me6LAI9jJKMYFa2Ls47undOrPQdl+P91p8cU0BsyJIeaOf3Tz39KFzpl6QpL
	 60lhm7xUubvi1pZgvqmxkqqKI98gerU7wooK99Ydb8hiq6vK8ABdHSigqS2U8ES2RGAgx
	 3d/fkr1mlSymNcY60PKWyBGyYd9rhzpvoP98qNp+YKN60Zhxe0Nu7Q01Cu15VMvJvnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=MgR6dqEr;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD222606A31F;
	Mon, 28 Dec 2026 10:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD222606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=MgR6dqEr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=d0LrLXW8g5NItxgmrOH9b5a9Enu1iML8t1pohkYHB60=; b=MgR6dqEr2qDf
	zSv8swkUn+RXc9RpdBQ5PiYlWSuaVE/Cmd6lpQA/Sk2q+MGYV/ySzU0WUxkpSb3pH4cnfG7eJZGJl
	JqEDPGMSi6Qr1+znAxUAWR0vbpMj/t6PBeAE6dj3qnsPpJ2nm8F/DB7uHHqQjQzUPPt1lQE64XoI3
	6cU0tRjQNOEogBYIOlqgsvbB5SkROKB8rkM5Ph0h6CP/uxUgkIJxapyTJComUKwGN90oy0epcSisr
	DYMNj1NIC5EcvkC9xHJl7sEm8Wo8c3qfq6kv/fYTHWrcV4kpnW6rklgkDir9e8Rxp4aTFXvyog9A9
	2AUgeIqR/9R1Pg4bJq71oQ==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xi8Bm-00C1Xx-2A;
	Mon, 28 Dec 2026 11:43:01 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: shuah@kernel.org,
	kees@kernel.org,
	akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Aleksei Oladko <aleksey.oladko@virtuozzo.com>,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Subject: [PATCH v4] selftests: x86: test_shadow_stack: return KSFT_SKIP when test is skipped
Date: Mon, 28 Dec 2026 12:42:58 +0200
Message-ID: <20261228104307.3797742-1-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.56.1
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

From: Aleksei Oladko <aleksey.oladko@virtuozzo.com>

test_shadow_stack exits 1 when it cannot enable shadow stack and
prints that it skips, so a kernel or CPU without user shadow stack
reports a failure. Built by a compiler without CET support, it exits 0
and reports a pass. Exit with KSFT_SKIP in both cases. The first
enable stands for the support check, so any failure of it is a skip.

The checks that cannot re-enable shadow stack or enable WRSS run after
shadow stack was enabled once, so they fail rather than skip: print
[FAIL] for them. A failed disable and a failed ptrace test now end the
test, like the checks next to them, instead of running the rest in an
unexpected state.

Signed-off-by: Aleksei Oladko <aleksey.oladko@virtuozzo.com>
Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---

Changes in v4:
- Keep the uretprobe test a skip when the uprobe PMU type cannot be read,
  as Rick asked; v3 made that a failure.
- Describe the [FAIL] and early-exit changes in the message.
- Link to v3: https://lore.kernel.org/all/20260323104536.198738-1-aleksey.oladko@virtuozzo.com/

Changes in v3:
- Fixed incorrect return values in test_userfaultfd and test_uretprobe
- Link to v2: https://lore.kernel.org/all/20260322233938.190526-1-aleksey.oladko@virtuozzo.com/

Changes in v2:
- return SKIP only for "Could not enable Shadow stack" case
- Changed message from SKIP to FAIL for remaining cases
- Link to v1: https://lore.kernel.org/all/20260301014733.454260-1-aleksey.oladko@virtuozzo.com/

 tools/testing/selftests/x86/test_shadow_stack.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/x86/test_shadow_stack.c b/tools/testing/selftests/x86/test_shadow_stack.c
index cbe7ca4ebd90..177cd71de808 100644
--- a/tools/testing/selftests/x86/test_shadow_stack.c
+++ b/tools/testing/selftests/x86/test_shadow_stack.c
@@ -35,6 +35,7 @@
 #include <sys/signal.h>
 #include <linux/elf.h>
 #include <linux/perf_event.h>
+#include "kselftest.h"
 
 /*
  * Define the ABI defines if needed, so people can run the tests
@@ -64,7 +65,7 @@
 int main(int argc, char *argv[])
 {
 	printf("[SKIP]\tCompiler does not support CET.\n");
-	return 0;
+	return KSFT_SKIP;
 }
 #else
 void write_shstk(unsigned long *addr, unsigned long val)
@@ -1069,21 +1070,21 @@ int main(int argc, char *argv[])
 
 	if (ARCH_PRCTL(ARCH_SHSTK_ENABLE, ARCH_SHSTK_SHSTK)) {
 		printf("[SKIP]\tCould not enable Shadow stack\n");
-		return 1;
+		return KSFT_SKIP;
 	}
 
 	if (ARCH_PRCTL(ARCH_SHSTK_DISABLE, ARCH_SHSTK_SHSTK)) {
-		ret = 1;
 		printf("[FAIL]\tDisabling shadow stack failed\n");
+		return 1;
 	}
 
 	if (ARCH_PRCTL(ARCH_SHSTK_ENABLE, ARCH_SHSTK_SHSTK)) {
-		printf("[SKIP]\tCould not re-enable Shadow stack\n");
+		printf("[FAIL]\tCould not re-enable Shadow stack\n");
 		return 1;
 	}
 
 	if (ARCH_PRCTL(ARCH_SHSTK_ENABLE, ARCH_SHSTK_WRSS)) {
-		printf("[SKIP]\tCould not enable WRSS\n");
+		printf("[FAIL]\tCould not enable WRSS\n");
 		ret = 1;
 		goto out;
 	}
@@ -1145,6 +1146,7 @@ int main(int argc, char *argv[])
 	if (test_ptrace()) {
 		ret = 1;
 		printf("[FAIL]\tptrace test\n");
+		goto out;
 	}
 
 	if (test_32bit()) {
-- 
2.56.1

