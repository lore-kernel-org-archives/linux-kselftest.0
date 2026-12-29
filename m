Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518200;
	b=SxESLENul5wcEMaoO0sZ01cENVu0R3xHa98xYtXbL6F/tqq8D0PKZszWu61OVueQLf1m
	 7ErwVgbktJ9qV8qg4fUtZCmA7KPHzK10sEHwp5xKxc3CLUWaKBkd9Aa+MdT0JYyxdYTxw
	 wIeqsK2UAXBI2hb5ejvVfIlPyKRL8u2/nvRdAC5Jm1EvmTcb9bxwIkkqrIa7bsFK4/2hl
	 Xia9jeXH5v0Unf7V3fryyreei00MY0eULwYXh/hKj1DrqDKd5lUsruVohyLItqrs+wGye
	 10dUNvynPufhZJDMM1BvE9mbFgQHxaWF8LMU0fczw3iZjhPkShkjqN6nwJIPcgs7j4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518200;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GXewkHFXOY4eREKquvaT3ZfmvF+WZuedA3ueuD8SZfo=;
	b=konYpCmLxxRlPPqM5vguQMFfuTMK7KXa2zilLTrdlUkRMPKb2AlO3cGc2VRZW3BMhfD3
	 BPGvKYhyzu7i6Z9pHAlDLHgRM1ipBjYtItcXZfPvaff8t/J20DBE/8soAMBjc4HJuNTAW
	 lnWYnFVfYGj9tz2JHl/0kbNKfQTh2Z7wJEdCOUaaqLVZoG/nfojpu9JWNkbReMuaC1UcB
	 JqI6i5s0Hptp91UJu3iXs/d43ee+L+90Dkuy7dnZvpjylZzdEGaUftCpwrtwqkK3ahCUN
	 4uJ2qNPD0L3wCSYB2KPGKfK2tTJPq+Dr8FwGoOQfmtzAAaA4GrUyAdIjm04UnUmnutw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=dY8YgATX;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD11606A31F;
	Tue, 29 Dec 2026 04:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=dY8YgATX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=GXewkHFXOY4eREKquvaT3ZfmvF+WZuedA3ueuD8SZfo=; b=dY8YgATX03mr
	tHeQubDYLM+/aoOMUH7MU7Z4wnMMrRXhMt8i16NsG7lc0c9hdNS9DS76mMM7Jz+H9Bpy+vNMy1HWL
	0gFsnkWqCRUTOcAIlTEIrZ5gJrAp1KkAp7dBOCIUrCvmOdHESwhk7bMFIfgxFt3zjbEPb5CstMaar
	KSjawpnBOKCiEyhn+/nGieWn+hKUtBy9odxhfgBTnks2VXFG6G1Fa70DJSXhoqKJd7iugSVYqvwxF
	GUsM1dt9wXAH285su1thQSI3DGswtEleUDUBFMTuD0/IvEBErQw4sSU96IOYP7xktWFTIXeZOrFP0
	7qx/Z02pSEojkNfCAnz0Ug==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xiOjc-00FNHm-0D;
	Tue, 29 Dec 2026 05:23:02 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Shuah Khan <shuah@kernel.org>,
	Mike Kravetz <mike.kravetz@oracle.com>
Cc: linux-kernel@vger.kernel.org,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests/memfd: fail run_hugetlbfs_test.sh when a test fails
Date: Tue, 29 Dec 2026 06:22:27 +0200
Message-ID: <20261229042234.4184020-2-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.98.0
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

The script runs memfd_test and the fuse test on hugetlbfs, puts the
huge page count back and exits with the status of whatever ran last,
so a test that failed or aborted was reported as passed. Exit with a
failure when either test did.

Fixes: 8eecdd4d0402 ("selftests: memfd: split regular and hugetlbfs tests")
Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 tools/testing/selftests/memfd/run_hugetlbfs_test.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/memfd/run_hugetlbfs_test.sh b/tools/testing/selftests/memfd/run_hugetlbfs_test.sh
index fb633eeb0290..083bd72d9d41 100755
--- a/tools/testing/selftests/memfd/run_hugetlbfs_test.sh
+++ b/tools/testing/selftests/memfd/run_hugetlbfs_test.sh
@@ -57,8 +57,9 @@ fi
 #
 # Run the hugetlbfs test
 #
-./memfd_test hugetlbfs
-./run_fuse_test.sh hugetlbfs
+ret=0
+./memfd_test hugetlbfs || ret=1
+./run_fuse_test.sh hugetlbfs || ret=1
 
 #
 # Give back any huge pages allocated for the test
@@ -66,3 +67,5 @@ fi
 if [ -n "$nr_hugepgs" ]; then
 	echo $nr_hugepgs > /proc/sys/vm/nr_hugepages
 fi
+
+exit $ret
-- 
2.56.1

