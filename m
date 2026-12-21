Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836764;
	b=sXdwNzfyQ35zkw4wT3m3JQrex/98eJTZ9ZQW8i/trodJFHrSYc3yDP+xMRBZinQx32uw
	 qz0+EW2sbxjqKPfqil16nH63bpE9kXzvQ9FzQquxTRS/ojwggn93QuwIWhHj1Sf/2/ah5
	 HuCWxMtFZOdZpJXICUVwtQcKPaPP+lLJr+luuQvcvgIKCBHIFcjnFClzXpXxSTKO2Mpoc
	 cs7hXB9wBKhJaHfrZfahHrBHzQRZvNGh6zaE5E51T3+e5OATZ6utDDYHX/4+e8hIZ0aqG
	 gFo7z9zAEIS3sXimSnw954sEg390QAp9FM6D9LdK6bEhABESDEaIha59tHdmzh/5Z4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836764;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=uwPy/cDSuols5Si9jxjEyaRLk2kQlqmWwC5RVHr7qpc=;
	b=d3+8YlGnNUanhedq6V52sZYVbvpOJqWe/daOEskY2OjlSsJ59e9hsV0pN1knTfHPueAq
	 0FndyX/X8e1yrlpB+RB96aV31fiJap64u8OjXVtJnVdBkv+9GoYrV+LQNQ590oIR3kGi0
	 ZK8rrRI0mbELxsKI2Fg3ge8Vx+nMI1Z3GtOJfcdS3o2uopvD1N3JKYOWEmdcHiOQ99t+h
	 wkbT8lsqdx6BTRRKcqkzQuEgmCkPhJYwqvU83LWn4e9OKamvANSvvsKb4TxuR+krFU8t+
	 q/vwNLrJgcc1Je90kS3HumqYn6Jl8Hr7CZAALsPIVIthysCK4dw9117APkyoUFNBj1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=n+HlGsdo;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B92E606A333;
	Mon, 21 Dec 2026 07:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B92E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=n+HlGsdo
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=uwPy/cDSuols5Si9jxjEyaRLk2kQlqmWwC5RVHr7qpc=;
	b=n+HlGsdoIBUfFNaFmz/I/ew3RDkJjrsgXrOQk9X58nWRbg9l7UWvaaEWoniOboMqRyw7ixLzU
	jjHLuotCU6qsH1df+qGaIQEki2sw7UYSqPLgwDmLl6lTtP+8Ngybu32RqX822D6GJq2LaBz7dgH
	RcFiICfEcuEoXrHYs7EcPqE=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jt8Ps3NcBznTwB;
	Mon, 21 Dec 2026 15:04:17 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 5DD3940578;
	Mon, 21 Dec 2026 15:05:54 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 15:05:53 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<kees@kernel.org>, <shuah@kernel.org>, <maz@kernel.org>,
	<thomas.weissschuh@linutronix.de>, <ebiggers@kernel.org>, <tglx@kernel.org>,
	<kmal@cock.li>, <yeoreum.yun@arm.com>, <linusw@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 2/2] selftests: sud_test: Support aarch64
Date: Mon, 21 Dec 2026 15:06:07 +0800
Message-ID: <20261221070607.1793569-3-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221070607.1793569-1-ruanjinjie@huawei.com>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)

From: kemal <kmal@cock.li>

Support aarch64 to test "Syscall User Dispatch" feature with
sud_test selftest testcase.

On a Firecracker microVM (KVM, pinned vCPUs), sud_test passes 7/7 and
sud_benchmark shows the same interception overhead across vCPU counts
(median run of 3):

        vCPUs   Avg syscall time        Overhead
          2     332ns -> 351ns         5.7% (+19ns)
          4     334ns -> 353ns         5.6% (+19ns)
          8     333ns -> 352ns         5.6% (+19ns)

        # ./sud_test
        TAP version 13
        1..7
        # Starting 7 tests from 1 test cases.
        ok 1 global.dispatch_trigger_sigsys
        ok 2 global.bad_prctl_param
        ok 3 global.dispatch_and_return
        ok 4 global.bad_selector
        ok 5 global.disable_dispatch
        ok 6 global.direct_dispatch_range
        ok 7 global.dispatch_range
        # PASSED: 7 / 7 tests passed.
        # Totals: pass:7 fail:0 xfail:0 xpass:0 skip:0 error:0

        # ./sud_benchmark
        Calibrating test set to last ~5 seconds...
        test iterations = 15000000
        Avg syscall time 332ns.
        Enabling syscall trapping.
        Caught sys_ff00
        trapped_call_count 1, native_call_count 0.
        Avg syscall time 351ns.
        Interception overhead: 5.7% (+19ns).

Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>
Signed-off-by: kemal <kmal@cock.li>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c | 2 +-
 tools/testing/selftests/syscall_user_dispatch/sud_test.c      | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c b/tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c
index 073a03702ff5..6059abe75cb3 100644
--- a/tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c
+++ b/tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c
@@ -41,7 +41,7 @@
  * out of the box, but don't enable them until they support syscall user
  * dispatch.
  */
-#if defined(__x86_64__) || defined(__i386__)
+#if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__)
 #define TEST_BLOCKED_RETURN
 #endif
 
diff --git a/tools/testing/selftests/syscall_user_dispatch/sud_test.c b/tools/testing/selftests/syscall_user_dispatch/sud_test.c
index b855c6000287..3ffea2f4a66d 100644
--- a/tools/testing/selftests/syscall_user_dispatch/sud_test.c
+++ b/tools/testing/selftests/syscall_user_dispatch/sud_test.c
@@ -192,6 +192,10 @@ static void handle_sigsys(int sig, siginfo_t *info, void *ucontext)
 	((ucontext_t *)ucontext)->uc_mcontext.__gregs[REG_A0] =
 			((ucontext_t *)ucontext)->uc_mcontext.__gregs[REG_A7];
 #endif
+#ifdef __aarch64__
+	((ucontext_t *)ucontext)->uc_mcontext.regs[0] = (unsigned int)
+			((ucontext_t *)ucontext)->uc_mcontext.regs[8];
+#endif
 }
 
 int setup_sigsys_handler(void)
-- 
2.34.1

