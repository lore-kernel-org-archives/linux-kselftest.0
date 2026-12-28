Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454813;
	b=LjpkkWihb9/4gqZkphi9leXAoFvnNhygwZiaCQ6Ju5H7hHUXbr1KzZ923u8mOEm1GT6w
	 qtWNR6en/JadiipQ+VaDajSsiBrPttFoZAT9Fda4dy18Wz9SxGL4mG9LG8D5cXkrcJSMr
	 9sxOo49ki2miFR0SaeGqA6LQW6I0wSpFSX7Zbc00pc1PYa6IBBVeCaRxO+CgjOMqtZGsp
	 XTGJIN8h9N6lCr5h8hIJKpTFm5d0JefbmX04lAiaI9UGJEQO5YcLSdKNLSxD6fDq1g1/7
	 J58X6bE4TsVsz7J3EAXg5xyIppSAeHO2tKB6Rca/gymW7OWanU0/URpHOiHbAErvbUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454813;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xK1waSDQLHfvrFG0vl6Ko0jNlfdgoMYD6zjzaHw1hM4=;
	b=rYTaJaog+LhiE4SETVX0Mz0esI2M8T5WXxorJK3fMEwH9UaiCgGffNM0SLvuqBMPp01T
	 dGBigEJk9/EoNbowFtuS3RBUzq6tyjG89MBcZATAN348Ox6Mb3Xpcy4JD4ewWYU2Bd/Za
	 /lxOn/Ny5rkD4gCYqrK6PdCdaBuL2D/m/Z5flbm3qn6HZG+YXv+xY3o6E0OpIeeTfBOUX
	 vNu+ViEzcN4DqEpYRD8yxap2fnFFIz5WTDMjHMSwhRwXOmpbbcZDb3vTVd4R9mDaP3rLV
	 H6q9v5923ZbH/jh9PvLOA9rK6p5yEQ7zAtMMvBAa1uHu6e0UzlaSNPdKGO1DBARm0Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=Pn8885kq;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CB2606A682;
	Mon, 28 Dec 2026 10:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41CB2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=Pn8885kq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=xK1waSDQLHfvrFG0vl6Ko0jNlfdgoMYD6zjzaHw1hM4=; b=Pn8885kqRIp5
	wsoG+xe8rd9xor3fYAhxJixv6leFIXzSeGu1AwbwXS4GrGcKW2qLAol5ZYxSLYCaSyWl1fw0knXHg
	6s+Jdxkcm7N6QBLSAgfZItfN7XGpBNRjQeLSIORIoMpQomGHdrachCVKWBQIGVC+J19vRl5T7WJWj
	e3l1+ydnyG08qmej2+CYu5fiSbaSlEGJgBLf9faQJyaBNBrtkYdB/W9sD/bpl54yg/uYeTkvMsdqF
	OZJH1pOwVJie1PD90L8RUzy+a7LW3BBbdTCPlh/J7Xp3lnB+PoJ3gD+r1u0f093eo3calI7DvqJE+
	PGAUwqLWi07SyZC1yHc56Q==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xi8FJ-00C6RU-2M;
	Mon, 28 Dec 2026 11:46:40 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Shuah Khan <shuah@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Stas Sergeev <stsp2@yandex.ru>
Cc: linux-kernel@vger.kernel.org,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests/filelock: clear the struct flock that ofdlocks compares
Date: Mon, 28 Dec 2026 12:45:06 +0200
Message-ID: <20261228104507.3798137-2-eva.kurchatova@virtuozzo.com>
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

ofdlocks compares the results of two F_OFD_GETLK calls with memcmp().
Both are stack variables whose fields the test sets one by one, and
struct flock has padding on x86_64 that F_OFD_GETLK copies back to the
caller unchanged. memcmp() thus also compares leftover stack bytes, and
"F_UNLCK with len==0 returned the same" fails now and then although
every field matches.

Clear both structures before use.

Fixes: bfe2e8f56907 ("selftests: add OFD lock tests")
Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 tools/testing/selftests/filelock/ofdlocks.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/testing/selftests/filelock/ofdlocks.c b/tools/testing/selftests/filelock/ofdlocks.c
index 0ab484cb075b..7a91ff1f7bc8 100644
--- a/tools/testing/selftests/filelock/ofdlocks.c
+++ b/tools/testing/selftests/filelock/ofdlocks.c
@@ -39,6 +39,10 @@ int main(void)
 	int fd = open("/tmp/aa", O_RDWR | O_CREAT | O_EXCL, 0600);
 	int fd2 = open("/tmp/aa", O_RDONLY);
 
+	/* memcmp() below compares the padding too */
+	memset(&fl, 0, sizeof(fl));
+	memset(&fl2, 0, sizeof(fl2));
+
 	ksft_print_header();
 	ksft_set_plan(5);
 
-- 
2.56.1

