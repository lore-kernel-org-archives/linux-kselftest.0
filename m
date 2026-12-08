Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750664;
	b=rEaOBUwSTdIfsdaMq49L81mLg/52W7ZOt2V2GceXX7SMTeeRk+lUKw9wBT9nJLPTx2e1
	 va0FX6xScgx6faltfWiWCrg32W4ofFoMqQEWwwU+lgLr+O80zAY1dtxf8dBpiLFKH//aQ
	 WjFW8EcrQlClhg80nQRByayKMl0bChQ6MBNbypo0qGiFYQuSlgCsJtkwXReHuAu0bkMRR
	 YxLt8UD7X7u+r+A2kiMjHVJwwEdo88LhixLZde1AEEtP4pzLPlk3BiGAAvNkGnAkUGYAa
	 97/edoWkrSU3aH5LRFbs7FA0Z9R5S2/yRRzuwkoBrDNxKo1IgYbdtE8AxBGKZR5KNEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750664;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Scanned-By;
	bh=Mn1jHUb1Qy21Xpl88DgdcECPkR0sv75Yzr7/L7sh5cU=;
	b=TU2jhZ8H9TZx2fJQUWWonigq73uFH7xnjldwv+sEvEGsMoSvIRxM4JSIH3P1kYOnIvVu
	 4vTzWQ6BFnYBUKodGMGqTie7/pVeXmsrUYRY+vGT4OHn1HqLEB4reYsNb4p1QqfB461bJ
	 aWuXsE0x0eFLxTZL4U3RDW0MgE0bX8kAheTwEoV5tv3ZbOtK3rfPzEBGmFWyz2yqS7JL4
	 OHflcgq1Ll/IEJKPqSo3Sr803Vp964RiohLURp8sajMkyLebCiYKoWe0XRVXPSYOfQUBV
	 Hd0p4WDqTP+xypbDhABhZExGfEA+L2/jZdymSmv5zkHuXea4Fe8eA9e8EDxTxpq5hvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mbryv8Vu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91615606A32F
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 17:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91615606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mbryv8Vu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796750663;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Mn1jHUb1Qy21Xpl88DgdcECPkR0sv75Yzr7/L7sh5cU=;
	b=Mbryv8VueEZwfKnwZRp2N8b8jys7yiSnIo1ZxqZPd9dQQboAzjznKEoZiNSXK1YD3fR3z4
	qvII3tip9uEwy2I4N0cfnArKQhuYeJW1CBDCsFjbra7SkUIV/yTB189Mp1hI0vGyRNyR3p
	UqfA0thLCY8pAofH+IXiLyDdbxGvIjA=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-638-9Vx6oniuOtOOdDjUE42Evg-1; Tue,
 8 Dec 2026 17:24:18 +0000
X-MC-Unique: 9Vx6oniuOtOOdDjUE42Evg-1
X-Mimecast-MFC-AGG-ID: 9Vx6oniuOtOOdDjUE42Evg_1796750656
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 884C91920A51;
	Tue,  8 Dec 2026 17:24:15 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9B7B31956054;
	Tue,  8 Dec 2026 17:24:12 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: linux-kselftest@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Shuah Khan <shuah@kernel.org>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH v2] selftests/powerpc: Fix set-but-not-used errors with GCC v16.2 in ebb.c
Date: Tue,  8 Dec 2026 18:24:11 +0100
Message-ID: <20261208172411.894886-1-thuth@redhat.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

When compiling the powerpc selftests with GCC v16.2, the compilation
fails with:

 ebb.c: In function ‘ebb_child’:
 ebb.c:352:18: error: variable ‘val’ set but not used [-Werror=unused-but-set-variable=]
   352 |         uint64_t val;
       |                  ^~~
 cc1: all warnings being treated as errors

mfspr() is already an 'asm volatile' so it will be executed even if
the result is not used, thus let's simply remove the variable here.

Suggested-by: Christophe Leroy <chleroy@kernel.org>
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 Split from the earlier patch here with the suggestion from Christophe:
 https://lore.kernel.org/lkml/b2abcfcd-2d89-44a3-ac03-7354c3be2436@kernel.org/

 tools/testing/selftests/powerpc/pmu/ebb/ebb.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/powerpc/pmu/ebb/ebb.c b/tools/testing/selftests/powerpc/pmu/ebb/ebb.c
index 21537d6eb6b7d..764c6b2a97e9f 100644
--- a/tools/testing/selftests/powerpc/pmu/ebb/ebb.c
+++ b/tools/testing/selftests/powerpc/pmu/ebb/ebb.c
@@ -349,7 +349,6 @@ void event_leader_ebb_init(struct event *e)
 int ebb_child(union pipe read_pipe, union pipe write_pipe)
 {
 	struct event event;
-	uint64_t val;
 
 	FAIL_IF(wait_for_parent(read_pipe));
 
@@ -388,9 +387,9 @@ int ebb_child(union pipe read_pipe, union pipe write_pipe)
 		FAIL_IF(core_busy_loop());
 
 		/* To try and hit SIGILL case */
-		val  = mfspr(SPRN_MMCRA);
-		val |= mfspr(SPRN_MMCR2);
-		val |= mfspr(SPRN_MMCR0);
+		mfspr(SPRN_MMCRA);
+		mfspr(SPRN_MMCR2);
+		mfspr(SPRN_MMCR0);
 	}
 
 	ebb_global_disable();
-- 
2.56.1

