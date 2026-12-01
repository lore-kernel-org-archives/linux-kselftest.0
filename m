Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.199.235.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148684;
	b=dIG7TKFalV4mMhxYTlA7cJGUblrsVK056WdyAvR7m+FGt5i6Jp+vJtUV/ms53rEZTwqe
	 T+D4nlXS/RvTh+cNSfBDYk8Z/UNBZMbQ3o3sSSGnJGa5Rtau9x7e6Ya7Ylry+jsfOX9d0
	 5oMoOBnP774HcKGsvM5j27GEwE0V3Rm0jxoXsDY+LF9PcIldELCsN0NpeQgYppfuBfr/c
	 i6FvBRwtxQfO4SugP1W7Wszjlmv50IC+FEaRCax0SwnKlCl6sfuwXzV2FF5gdqBHsLB7S
	 ZuczvXJ5roQaNOySPYFcqunBqwDDaBiOV7UR08OBArwhlb9/NBkAfbopoaFcXWZfs7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148684;
	h=DMARC-Filter:Received:Received:DKIM-Filter:DKIM-Signature:
	 X-Virus-Scanned:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=temTQ4AtEgdHrzxWoKWX/z3YnTKySKi8uudCBKZ7nQs=;
	b=AMwpAfQasd0z01sKDpiHvp0EQCtBezBkldsRgjVVDJ2YRGjjwit9nlc3X54CWCJe7rJZ
	 vy9iUrvkaV3/bGdZyLv5DEWaqvep+tHBsxI1tDFJSR3H30RfA7xmfascb0PqdYWxx5UsG
	 QWpr2Gyr9aaZFePzc3SYtewIS8xZJJhgj2pOAe6OquRUCA4/u2UcKkn/H6uRTFGo3yVzo
	 5N5FZUrXTkhF/N5ssWnw8jEZrQidaiacWXazJM8qZXBQS4qvUFJDkQo+RhjOc3MyxvaP6
	 JafDHc5/rE7hAs/qNdqRREkiSRjKqwliHk4giDrZmISQdfWh3GqQlQhuJSDZOKTWh+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cirad.fr;
	spf=pass smtp.mailfrom=cirad.fr;
	dkim=pass header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=lmKM449z;
	arc=none smtp.remote-ip=194.199.235.221
Received: from retz.cirad.fr (retz.cirad.fr [194.199.235.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98B7606A31A
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 18:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A98B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cirad.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cirad.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=lmKM449z
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id 5A2CB20D4CBC;
	Tue,  1 Dec 2026 19:11:22 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id 37E2820D4CB6;
	Tue,  1 Dec 2026 19:11:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr 37E2820D4CB6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796148682;
	bh=temTQ4AtEgdHrzxWoKWX/z3YnTKySKi8uudCBKZ7nQs=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=lmKM449zuRAYsK2+CLmUtaX1t7FVz1tC/+7XO/pAg4SEM4eaXG0l/OtUj3v0HjirQ
	 3o+vXyPHQ0PBcv4Cm+jugFdvRPab33QT3/PYq04uZYvznifWcYO5KNKG17ZLP1476h
	 zKLF0SE7GGwxVx7462Zs14zntQvXDMvn+eOSPOCoUH05EWHL4HDpa3nNnhXuYgzrm+
	 OB/UfIaFTPYJkg4QzPmHkcmZRvmr3hqVfwbm0q0XTXx0HjBK+xo/AeLIUcO3Bj8XiT
	 yYDCS9EdmzuDHfgyXud7Fb6YuILt4PugZz3LdSRH4Ql8De+tFW9yP7SM+e5M97Phj+
	 Aj7Sn/zgvDPnw==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id Ho70RKmtko0S; Tue,  1 Dec 2026 19:11:22 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 9E83020D4CBC;
	Tue,  1 Dec 2026 19:11:21 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Shuah Khan <shuah@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH] selftests: riscv: Check that hwprobe clears the value of unknown keys
Date: Tue,  1 Dec 2026 19:10:45 +0100
Message-ID: <20261201181104.1436476-3-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130225324.1375872-1-christian.sagstetter@gmail.com>
References: <20261130225324.1375872-1-christian.sagstetter@gmail.com>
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
Content-Transfer-Encoding: quoted-printable

Hi Christian,

Tested on a Banana Pi BPI-F3 (SpacemiT K1), v7.4-rc5: the test passes.
Testing done with the help of Claude (AI assistant).

Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI-F3

Fr=C3=A9d=C3=A9ric
