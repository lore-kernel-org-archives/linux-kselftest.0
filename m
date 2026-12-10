Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862947;
	b=Fxzun48IxUzBwTG//Tju+WM+mCyC12tqjrpfxn6juPyaPL9nL34t7ogqTjrRlDeI9Bl+
	 2sb5DJPrb9Bi71oB8gOn8iRRVLt7gZHIcfYYdk6DozNeYxUTM0AVXDIrTPGZ9soqQRJzw
	 Iq2kD4tVRq6yDWgQi+zWvmfliLMorfl13F+0LtPeIqaDCPsZsUer6XXWBZXGYQBHhesot
	 7VaVyL53lpOLl9bTJOHsO531tlOWaXr3OvhrDhmT31xhv24N33RQ0NRnsb1v0y7yi6gya
	 J7h1q47cAG24sQtjQ4Q76ZAVGw9JMmNHCxth5uyKmKx1kc9I74lB/PMNKxaAS6cA7fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=juMgT/9lnSPjxoyCi9qKGPQbNL+C4SMAbCfmYmSjbBI=;
	b=KsuwTxXKvASxBBBKXDZ67G1kULoh0G4yKSzFVp6LeXB9twMinpL9aDLmEBSkFCHGYgzA
	 DbIK6n6PnhXRAgumEKe6y+rcPlmqBZo1BP8wjFZj3j38Pv9rPXHGbcEnTGf16hPFGZy9p
	 ejRNoTHpMscilcoERWxwgT9Q+SO/L9lx2IUjioeN+Fs2gANNvFt2EyFLHTE2tjl7NjS+G
	 G+X3/+ysE+KOp3fh9YYu3IHKzgYUezJyvlm2e87Kw6Bl8Wf1JFWX3riIpMLKtKa/Td12Q
	 O4rzrrtuhKTozNeEARIJP2B3Y6eTlK69jwPdtGpo8Xi+KKHvKUWawIFghaBRgju18Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="J/8gqjwg";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D06606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 00:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J/8gqjwg
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f07a960666so13281115ad.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 16:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796862946; x=1797467746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=juMgT/9lnSPjxoyCi9qKGPQbNL+C4SMAbCfmYmSjbBI=;
        b=J/8gqjwgEX9aVffjRTOTWNr2VMIYsdelom6R3bPAQHDbJ7UtOLiQ/7BJDh4X6ka1/L
         fzVkMqdHgQ7hcTuRP7vnsE34fellVPWM+iLAPJetjfLOrm8o6sPJMuCtYuoVRZqdVLRd
         A7exuwcGnOEDMDDO+yVfV+bLU/H7hN2dQma2DdX21RaCPr+Ze8TFiv2VkZgX3J/FgXkq
         wIlYZcRi74GvIffuteq5Llv49bLtAyIpf+ZvfTCzdf4u36Hbf7c5nASItv/R6hdE3o9X
         HJWVJ38Kh/aAoxVoVrLGLTrPofPgAWfo3f1KmoWxXVSeLpNcAVyIjPMca5vyMBqzWfgn
         ROCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862946; x=1797467746;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=juMgT/9lnSPjxoyCi9qKGPQbNL+C4SMAbCfmYmSjbBI=;
        b=xxpNZWbqOO2kpQ+JJKwWPAzRQ2BF7nN/h3G8869objTZ/x+ARQKXYOzip9WIvGlkId
         +FDwH5+egFSognnOlkZRW4isn00ipsRrLjtYPePN4ERIwgowjRRAtc1lLllK0Ksj0Aoh
         h2asrDRzKB7qmNnbNcG6c6xK5KqmBeR3g1nQpq6NQTEPBCHs3fl1vuudwTOQgzOxu6km
         SBrc6xvWWViuICT4+Fb2wwmgMPb6lKBJIkL5aaVeRHvJTddeO47lGSDQhzQ6fxVAbtVb
         eugrzTx8GPTrU+IsXFu4TGXaMLNesHfdZtZ2DiArHHrHkgdzZDMOsJU555g2fDbdF+q4
         o67g==
X-Forwarded-Encrypted: i=1; AL+hErEPSDP6Nh2W0/V84pVzuMYXqh50WyBOtdA4w086dOyvT7Db72Xj+x4rmUIVJqKuTqDCaHBBYM7ITzIYdCHTc2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDRe5DXNygZRfZSQOkDM+yha0QTdhCSqPVsGIMrwV1H+3NcljT
	/674y66lpJi84wApNnaedqECel8VkzNnNOZvEtqjbZO07OiLkQgH9ZYwQj4QlELx4dc=
X-Gm-Gg: AZFdTZd+wqRIejWx4PAbAr4LxS9HcNNQgK1NFiDqCsX0wh5qEahANr7Eq2LBqKr29fd
	OBRhGxZb2kewmRvCGFFZBRAuNDChNx5ylP28AS2ZLTHNux0XkRjPFmMb2j4gMvmdhGFjDWZg7G7
	w/75+4k1+ZXzXDiyvPERUu9LA9q9OqwBFr0kyliCC8MScfUlaSKC90iA+y4MTtYlgq3NSfrmyY6
	rTPJ3HHrCvaoh8tzXAMLi7g3DJ1vi0e6F0v/+6iFYwVdSlIgJRQuPZ3aiRs6/9NvqDhGjLOI+RE
	lziV9xRScvyBF5k37n/mEyhkOQqe245hT0f1Plp5/GVMwAwCyUKpzLi4Ep+D4pLSXpw6VoPd5qd
	18do82NcxwNqumzVvXyukSC60jhaVLEcfQF004j/idkxMyO7H87sO6YZfH+SHc50ovGftXj2DX1
	3elggiZ/xjwN+cNh9pinurLAnVtt6JmAMQdEV5KOdGadpROe/rXL9KXHbe4bTc6w8YhgxI4inm4
	yfqIOU3Gu0aUU7savnzbHov0KoUPhEPsUCcW6/AvuYHrcV6MYM4KshWHoHg+5dpdH7gOUq2ZaQF
	p4d9HAEc19/nP4++xKX9MKy+S5T34AbNGf3AavRB/PPz
X-Received: by 2002:a17:903:985:b0:2ed:f9c:3e5b with SMTP id d9443c01a7336-2f42c53a0c7mr43347355ad.52.1796862946226;
        Wed, 09 Dec 2026 16:35:46 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:43::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dde73sm27075845ad.46.2026.12.09.16.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:35:45 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mohsin Bashir <hmohsin@meta.com>,
	linux-kselftest@vger.kernel.org,
	Joe Damato <joe@dama.to>
Subject: [PATCH net-next v2 0/2] selftests: drv-net: netpoll_basic: check the device after netpoll
Date: Wed,  9 Dec 2026 16:35:35 -0800
Message-ID: <20261210003539.3106602-1-joe@dama.to>
X-Mailer: git-send-email 2.53.1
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

Extend netpoll_basic.py to check that the device still receives traffic and
does not have a TX queue time out.

The current test drives the netpoll poll path, but only checks that
netpoll_poll_dev was called.

After a recent discussion about a netpoll issue related to a series of bnxt
patches [1][2], I thought it might be a good idea to try to extend the netpoll
test a bit.

The issue addressed in bnxt seems quite hard to trigger, but I imagine there
might be other drivers that mask the IRQ when budget=0 and then never re-arm
it and extending this test should help detect these cases.

Tested v2 on a Broadcom BCM57504 (FW 238.1.138.6) and the test passes.

Thanks,
Joe

[1] https://lore.kernel.org/netdev/20261207223627.1713589-1-joe@dama.to/
[2] https://lore.kernel.org/netdev/CACKFLi=kCau+yvw9aSoEwyCYbbDG9bgCKSWRnJPSEAujg-ZxHA@mail.gmail.com/

v2:
  - Use cfg.wait_hw_stats_settle() so the RX check covers the
    device's stats refresh period (Sashiko)
  - Update the module docstring (Sashiko)
  - Since I made changes to patch 2, I didn't add Mohsin's Reviewed-by
    to that patch.

v1: https://lore.kernel.org/netdev/20261208192840.2808568-1-joe@dama.to/

Joe Damato (2):
  selftests: drv-net: netpoll_basic: report the number of polls
  selftests: drv-net: netpoll_basic: check traffic still flows after
    netpoll

 .../selftests/drivers/net/netpoll_basic.py    | 48 +++++++++++++++++--
 1 file changed, 45 insertions(+), 3 deletions(-)


base-commit: cad3772a681669b72212b4d14f4c1ea8b9436917
-- 
2.53.1-Meta
