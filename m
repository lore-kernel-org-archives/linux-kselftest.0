Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481276;
	b=JRsnXx/Df4mqRyqqT4y8fbWZciQWy9qhtHADFTLLsgolf+bVLTmPFcLuR5MDAolmqM3r
	 DNma9O0AbM3CFozUOwA9yY28UPbsnHVixzehN/qV/rLYxm8iWr9gsM9eEj+X/Idv4yYe2
	 dIYih5hC6/PlMwZ+jfO3+lAjKb0ZHhpau1cxb4cte2uWXCdvfoTRUtJY6KmGxjj4L/UYV
	 icpeQwJZAhaWHCdE2sy+cvKG4IFwIr73RZj/WUpe6oCjTsQBS2SrFanehDgjQrikVqrde
	 KWDLbDPgIvBtKlFTirUrkBwZSMkWe9s1RJBkmTo0NhSbkTx3eZvBbEEYU7nCGYQKx4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481276;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9yTgN/QMHDUyO1aNZyDQV8392Ibcu3ZJvffYDzV1YU0=;
	b=ETd5RE1hQpw+2wbrQNpXkSNMoJCOWisVUhzkUeefTvirNp2mgyF4EBN2S9Kv1MwaZBgK
	 Vz/qqgHgYVbPe5pZP3KBEUE7RWy21uxeYeGgm9ea2Om5EkMMv8uE3dAY4BABrJv2EyhX7
	 sPmHK3+IW+zBiCdV4fehNFLGFDaz0oEu6ikZ1GvuSmkwRD6bgFM4ZI8GwaRowjRu1nBCD
	 FLsNkrtjDL2pJ7RIT2vYvOyoyu+sgjiiEj7pvH1aKnTVS9VoqN4J74idOp86DjrvLVoJ9
	 dqb2mkirjSqtY5ESGnjoUCaj5BO10bZ0unZ27uLVyc7fiRqJwfIZ7ujLu5+d+awaNDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=Kte3dDvk;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB025606A330;
	Sat,  5 Dec 2026 14:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB025606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=Kte3dDvk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796481273;
	bh=wyUyh0w0TV3NqLpQhvqAc3axO8wWYLW5Nxvy3Z59Q0E=;
	h=From:Subject:Date:To:Cc:From;
	b=Kte3dDvkQ52K39eZjPnI2fO2IOXKFSN1Mg9gs9cCRsgfFYtECZBD3gaHfdTpLfyKn
	 kfsLAQyZrYqTfbybw8wvl3j1IIyJmdZl1k8DeVmnrro5lEEL7tbaZTyEqmlxvsJ1gH
	 u4PmFAKuYe7k8MRYs1MUWuGhd2GX1od90U5sGjK0=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Subject: [PATCH 0/5] selftests: vDSO: Fixes for alarmclocks
Date: Sat, 05 Dec 2026 15:34:27 +0100
Message-Id: <20261205-vdso-selftests-alarmtimer-v1-0-da2313f7e6b3@weissschuh.net>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwrCQBCE4auEXtuQDGjQq4iLNlMTW/KQ7kkQQ
 u7uqItafIv6N3KYwulSbWRY1XWeCppDRd1Dph6ssZhCHU5NqI+8Rp/ZMaQMz84yiI1ZRxhLkDY
 B8VxG5f8yJH3/2tfb377cn+jyN0j7/gEImrzLfQAAAA==
X-Change-ID: 20261205-vdso-selftests-alarmtimer-a2a7feed9eed
To: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796481273; l=1124;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=wyUyh0w0TV3NqLpQhvqAc3axO8wWYLW5Nxvy3Z59Q0E=;
 b=XGsOXg5NgU3+NzvxaXmOzSMVL3VFybog1zP/sITWqIrPkLkLh75rbtFAOrWZTrr1pKGHQTadw
 ypX5VAylE8VCB2bdcILt8uB3ReaQAgzd/E+l0clLoLwwlJqW020IN02
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

The selftests do not properly handle unavailable alarmclocks.
Fix these issues.

@tglx:
If you drop the alarmtimer vDSO patches completely I will resend the
series next cycle with these fixes folded in for better bisectability.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
Thomas Weißschuh (5):
      selftests: vDSO: vdso_test_abi: Split out the alarm clock handling
      selftests: vDSO: vdso_test_abi: Handle unavailable alarmclocks in clock_gettime64()
      selftests: vDSO: vdso_test_abi: Drop the getres syscall comparisons
      selftests: vDSO: vdso_test_abi: Handle unavailable alarmclocks in clock_getres()
      selftests: vDSO: vdso_test_correctness: Add tests for clock_getres()

 tools/testing/selftests/vDSO/vdso_test_abi.c       |  92 ++++++----------
 .../testing/selftests/vDSO/vdso_test_correctness.c | 120 +++++++++++++++++++++
 2 files changed, 152 insertions(+), 60 deletions(-)
---
base-commit: 30a76bfb3a5061f63442fcac2ef29c19bfed3f1f
change-id: 20261205-vdso-selftests-alarmtimer-a2a7feed9eed

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

