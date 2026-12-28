Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454961;
	b=DSzhFecjrbGC4jLlG39SZSkBko48AIZEa5lncMU3cQU69fDhIIUuihehN8OJhlZ1hPX+
	 1rz92zxfzZFT1qyftkqYJGiPooNlpk7Sk3wfdOChYkaZNK0nq6DPUzZnbki0fAsY3nRek
	 Sa1jBHiHmyKle3pzoK1DyfHKYTFg1n/hhfi7Sn3s7xLH8rOoyq5cN41Z9Cnx5WZkAgsaX
	 vP17RxJH0OjN5YL3+pNu6i625gQM2eArChVX23pecgkZoggwH26jOPU0ib+mEQO0fC8AE
	 cwKfnQ2fWyp8Qie6P6Gg9YNtN2HQ4mJnjRCbxHkHAkG14uR3kJyJfxuKDMfz/ZNzozw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454961;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9pzQks1rwrcoZem1Hr39TGEkHTodaFlzka3eCpeYh0E=;
	b=uYlqjHwSvlaNpZ79nRNp+9EIpSPX03qTRzOU616W6qzV29IbJED9DucJkWQwSe9vv8qq
	 WTEnB8yQfneTxxa4mWObMFQD1AJpZRCYJKKTeRRPj2OhNr5M2infklaFqXzocqN2fzarv
	 HbaDzH1joOy99qDUeVyfVT9bNgPGbw+XW7A3C8vULdZP2C+scCd5AHnRaDpBzWuxmh/GQ
	 DhkI6bOLni604/Bs+ugfThATZqutJz/ER5+cKxtlCH7Q5p4yPC1Nisy9KRCO1lgdNvoyw
	 7VOW7dtGs+9H1V9vC3tK3q01JJsG4VZBUp3uKHAybdHVkZhURe1YqlhUBOQaDqyStpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=tiR8rdvT;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8405E606A31F;
	Mon, 28 Dec 2026 10:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8405E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=tiR8rdvT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=9pzQks1rwrcoZem1Hr39TGEkHTodaFlzka3eCpeYh0E=; b=tiR8rdvT1gsW
	OU6x6xcB9APvVjsvNhjzUNXop3b/zd+28e//vpOncYfNaw5sJ8dVyPG41U+lWehQHQlpFe1RKRzcW
	MgDbkocWpZMG5DYXAzk8O9jqROcyQI18hHaPRRHXq4h6waGzajQ/ezb/JwOTiB0oTTPRfFqGs1KnH
	PHVgsopAISHgTIL8rzuN3TXFlDJt0mQkMiPm8tk5KRBQ98yoLSxqij9rWdUw76+Zp8KJjF6uoFXq5
	+WSf5ads5YkDUij21v690Bwh8Us0V0Hxj/NvKWrZtjUMveVAr9QLZqSm1uI21ZsIKtQv5WwnCrdor
	KT/MXtpA7y6+3AQDvP1uKA==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xi8Hk-00C8tW-0I;
	Mon, 28 Dec 2026 11:49:10 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH RESEND] selftests: prctl: skip anon VMA naming test when unsupported
Date: Mon, 28 Dec 2026 12:49:14 +0200
Message-ID: <20261228104917.3798889-1-eva.kurchatova@virtuozzo.com>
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

PR_SET_VMA_ANON_NAME returns EINVAL on a kernel built without
CONFIG_ANON_VMA_NAME, and every case in the renaming test then fails on
a feature that is not there.

Probe once in the fixture setup with a throwaway mapping and skip when
the kernel answers EINVAL. Only that error means the feature is
missing; the test still checks that an invalid name is refused with
EINVAL later, on a kernel that has it.

Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 .../testing/selftests/prctl/set-anon-vma-name-test.c  | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/testing/selftests/prctl/set-anon-vma-name-test.c b/tools/testing/selftests/prctl/set-anon-vma-name-test.c
index 5f9589534da8..2d49a5114497 100644
--- a/tools/testing/selftests/prctl/set-anon-vma-name-test.c
+++ b/tools/testing/selftests/prctl/set-anon-vma-name-test.c
@@ -80,6 +80,17 @@ FIXTURE(vma) {
 
 FIXTURE_SETUP(vma) {
 	char template[] = "./set-anon-vma-test-XXXXXX";
+	void *probe;
+	int res;
+
+	/* Naming anonymous VMAs needs CONFIG_ANON_VMA_NAME. */
+	probe = mmap(NULL, AREA_SIZE, PROT_READ | PROT_WRITE,
+					MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(probe, MAP_FAILED);
+	res = rename_vma((unsigned long)probe, AREA_SIZE, GOOD_NAME);
+	munmap(probe, AREA_SIZE);
+	if (res == -EINVAL)
+		SKIP(return, "CONFIG_ANON_VMA_NAME is not enabled");
 
 	self->ptr_anon = mmap(NULL, AREA_SIZE, PROT_READ | PROT_WRITE,
 					MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
-- 
2.56.1

