Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758127;
	b=aMIVqVNcszKWsPcH04AUq3vPnm2/ltbjP7lSIrEs3oBWNCjpeBbGE2jRAmFtCivtsMh2
	 qpB/ImtxpA/6VI6aDWy+hqrLEBjpDkWOsQte2y5g+/DK6sXgGxPNhT+qbxdJOxAkX7JCS
	 ztGxUsn7IYKO8947XrdEIdhMMEthC+WXzwJjMhZDV/8jTJvMHr5xrwSM9WlYeDhT4YIsu
	 KrwZaNoQ4zl2/iAI+FCMaIiMCw1M/j8OvOwwwdfY2b6C3+QYYTxroI5wZMH5tZ3NMRuN1
	 pu2HqWgQilkXyD5SDuKH9T+hIq6Pj7kgSTv5Y48vlvL2J5MGsCXzQqeCPfzbbUbVQyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PGXEvIO/4ob00Uh4sd2Prf6ElR2oy2uU6INTZ8V9CTM=;
	b=Pxy+xSEdf8wCiQ+At7tkqowzmo5xXTtw4Q2G7QEbuJ4Qa4wgV/0dMmzlwRkg3WUJRBWx
	 B+TEx+SMQpFsG/uFn9gko3tTBg26vWS3tnQQ1becYMW5bx9kip34TN8TRZRxSI14UIwGN
	 SJ7JgxPCXxhBLSKPAD98JmSrOCuxlyI4S3lmnJHmlFMUkJvx5px864t38Qe+sOJOOiaXn
	 Hn0KSDiqbgkGk81TZ77BFyUe+5GajqMMQIn7ObHQxRSpSoJ/QgQ1HEKtqG+YrcSWMbNuZ
	 8M6vdsK9loPthAc1RHL+LVY+bpXXaXme/wQ2cGQQ50BfCaXZMydlNcDwM7B+kOWUd8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LihWs0yB;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1238A606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 19:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1238A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LihWs0yB
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f11330e550so1481505ad.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 11:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796758125; x=1797362925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PGXEvIO/4ob00Uh4sd2Prf6ElR2oy2uU6INTZ8V9CTM=;
        b=LihWs0yBUP7/yOooK8IUjZrFYmWuJ0f5SGd3xAY7k4cZVBEZCSdbNt2FnFKFxKe42B
         Qrc6N9X5ElyVCAdeQPwH3gBHS1PVtvvbH06AR5Wvh4TyZVIG2M5dRNWmM0WuxpNrmG5g
         DBEZanvummjZ5Its0jpzOI+Iwi7V/6/LkkuvqLX07MP/DBb/NlkAN8LOjamrhp14BHc6
         UyiWlh5GWz+Mp5BqEsrqL2FSMBmHppgKj/h/DQizmK5vyJyZldEUA92M6eq4WoGSErMd
         a1Mw3gfYlwlccs3zEmdaxICjpWRw6OQgFBo5CHVt7DQ+bvgfCxnYypNdavYxf/R7JR1i
         AOEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758125; x=1797362925;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PGXEvIO/4ob00Uh4sd2Prf6ElR2oy2uU6INTZ8V9CTM=;
        b=N83XvHfHDIMGb5CFnAuKevmZEXdpyW7x0gzJ7rzAQL8B73/Ztlha/a4AQgC17LJFtt
         XXF7t8qVFQAe3yGXUsAAKLVQPa4DLj44lwtjBn7T3NmdmM5ArVpIWMiZ19HzcxnTjXdr
         KnhQ6kcxCS3ZItCMd69PDDxIee7F6CwjBJXoQ8rjfDF/bCQwLLEqnG34iLjJ9ZRO3HIS
         vG8sw316+6VCKYmg00GrZGjFLaW4xgtibM32R+xI76Ql8m7FYTyqrOTYgSISs6VXpSs9
         EsP4Kx/GEhNS+yqEP1SBlb9+QJBDprriRl+RoOANLS5ieBRhrgKRexPB3frXQEUHFrVL
         UIZA==
X-Forwarded-Encrypted: i=1; AL+hErEaA4CCWUVwvnGzstvqDGHY6Lr/K8qGKyz+Q86aURqWCt4re6635kraASiIIE0yJHQiy6It8H8y7pzgGJeZo8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFf/5tU8xsr/KWieBkGtYybQeR62eejFinLJZ0i11mo4VpmRq/Z
	zdHOOjARa1wmdFME52r3wMahpAxzlt3qUWrlQOAV2em/8FexiyhGs1zOO6KLLEo4W0s=
X-Gm-Gg: AZFdTZfEiBZKwpxihzcwUVM3/wN6Acbmoi+TJAPh06as0jHraDnjEn+zfE9cPVPH8/d
	UxBukr63cdMq9nou82EYR1mQSPYfZ9PpiTUfXcbla1U8ycw864OPmbuNRaY9cpmYGdJVCjuQpYQ
	X7eOkgKOCCGatVtf0QagXk+mINLCmhSq41WZwX3s+sYJQFhdMCimfn9h0qCARdZp963PP/leC+U
	DsgGEF2OlKaLcMVsGaIYcdQRcOqbYyIz5ig1jlgrGE//TFxskSxyFwtEDe0WjFXAMGKnJ7blS6Z
	C9Ufik5VUGA1dJq1igHyqn0OFqNF7HVeldZzbHQH3YzmNZtTwXBG/4IbI/+l+Y9lRrPEyBDSpSt
	Wcl459Z/lszG4tR+Vwx9yJ1UopL0ZeNrxDFa0K3ENFpOMh53WzcwjkDiyrpQ4hnQ2R2fnnwT9O+
	ldTqNSIDE76R8G9oE3bwIXs9t1cZv3i9/9fTy9vf8KUPFUSp0z0/rkcLy54WzESwDYDgX0UnvMf
	ihAz1yqzZOg3WK5KR3GigxQ6USDL+Uz3kGxEVmEvR8afNDRhuHMue6zysLGPj5lZoZYQoNCUnmj
	e5qLtn6KgqDFRF+++EKpHjfeivT0eSFlkr01JxIc465qI/Nc89CnSl0ozagANsk=
X-Received: by 2002:a17:903:4687:b0:2f0:458a:5de6 with SMTP id d9443c01a7336-2f42c55f503mr1994675ad.48.1796758125392;
        Tue, 08 Dec 2026 11:28:45 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:6::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5c31sm1026645ad.16.2026.12.08.11.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:28:44 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org
Cc: Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	Joe Damato <joe@dama.to>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Subject: [PATCH net-next 0/2] selftests: drv-net: netpoll_basic: check the device after netpoll
Date: Tue,  8 Dec 2026 11:28:36 -0800
Message-ID: <20261208192840.2808568-1-joe@dama.to>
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

Tested on a Broadcom BCM57504 (FW 238.1.138.6) and the test passes.

Thanks,
Joe

[1] https://lore.kernel.org/netdev/20261207223627.1713589-1-joe@dama.to/
[2] https://lore.kernel.org/netdev/CACKFLi=kCau+yvw9aSoEwyCYbbDG9bgCKSWRnJPSEAujg-ZxHA@mail.gmail.com/

Joe Damato (2):
  selftests: drv-net: netpoll_basic: report the number of polls
  selftests: drv-net: netpoll_basic: check traffic still flows after
    netpoll

 .../selftests/drivers/net/netpoll_basic.py    | 41 ++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)


base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
-- 
2.53.1-Meta

