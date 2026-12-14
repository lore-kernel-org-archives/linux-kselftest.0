Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291319;
	b=fWNYN+XnRTPJz7uKX2iBkT8ttB5XIpfPZ6Hhy4hVh5Df8rwAVeMsuPA5Ahf4TrQUFF5l
	 7+lFghMK/SFoZ2CouQWYbenS0ef5XlX6SZsOR9NdrCyxUUSQTNewDjw2Zs2F9djtYZteb
	 Ue+Pkh4NBREHAJ4r1S84JeMjYT9yv+DVk3h38PcxELxlD/+HX1Rx4tUUc/8pnuZ6g72xo
	 ArMfpLL2H99g9joCnzOJAhUl7362v90f4W1EgyCi+McRTKhnTu+4m0Hk1k9bXtv5UBO9n
	 cmrpnewrjmpFz4bh7zSBJfAzjdRO5TsAN9+u/qXdYVO0tFmHebcs9yyARvxq7yaA7CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wHKmTZzQaP7KVEKAiD80loqq5TYsSJ5y26P/Q8IrlRc=;
	b=3sTEp1Rjxvmb3PGMzzQreyKQN1Kx2sDJ55q3FUMUUY8c9S5ZyHV08p9Wx1tJ2/U+76gv
	 OOOEiwyvtMU79AHUXDlC4Xy5IGKhn/fQjYcrvG95EjRwBIWUQEEgwX/MkEmeTWL05vX5G
	 m8pD7gZLDOGAht0WT1yAvmaA7Np8Mw3pAu4tKX1ikOSl/DbXHT68vPWmea1fr0uc/1btG
	 soY5YVY+KlqLMmG9sf541yPtKvG47FqdOnwTkyEzVYg8n1vGfrulPrPHa7xkASPbmO0o7
	 AueuRo2h1tf851x5sM3h3EGCe184hBJM+h2rAydQ9wFc+5DPnfu29WbXggr4t+H0olw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=nh55ib+E;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEE860A3836
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FEE860A3836
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=nh55ib+E
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so114621eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291318; x=1797896118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wHKmTZzQaP7KVEKAiD80loqq5TYsSJ5y26P/Q8IrlRc=;
        b=nh55ib+ET9lb2Sn8TtavnvFOQtYBxydgLKPyv65upz5YdA7+aMPVA5ulI7uV98f0Vh
         1HSR0WwHMLakpRRCQvAfW4up1Q7M04uHXIq34BqRRODbPAl0Os4kqOQPwT2Ku+2eEQzM
         SJX/KQcfbuId1OKBeK7TEvPdWbXC6kkcinM68gEN+PZSLectsBygS1UdEfJq2TWGdEQL
         AHam+JTuESHkdWtre9HP7kzEex+EV4EdrABjH19qEiQ1uN0pw79ZogVdgOtBdmVsPx4L
         jZvih+Zv6pcMPwJwDSQcbh4TN7ZzrIUNdGPXvV1bjAwI1cvO06hT6gBkHAC2CjRtIx+2
         ePXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291318; x=1797896118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wHKmTZzQaP7KVEKAiD80loqq5TYsSJ5y26P/Q8IrlRc=;
        b=04o/Ype4K3bas04ZBGXrVH92KhNFoD3kv4ClsNlbLp/rLJhowxTh6PsT6S0lrS/YK/
         RI7GhGyhhqaSqX0stIcaZostpqRroxuzMBe6uI+czh7YXtKJ7aJQYIfoECiCjY87qhvc
         Rg0vxyZC3Towyi8kzne0Xb70iscNO5hUso3jntS99sgRpjyUmRZzSCeRluOX4/HCinkz
         808DQtMq1udg+qgYwTXDTPZRx8qEbYubELk2Mgu5AkMwUJ+IiGca/rtXSg7Apgh76VK1
         Pt04w0bRYFegjZqMiAkey4t5w9VRB3cj1pl/bsEoEfTmU81beJ2v35/8p34gY26kggZA
         W+QQ==
X-Forwarded-Encrypted: i=1; AL+hErE7marNElq/zXsEDV6KzA/SN1Yq8bElA44D648s17Ux7W45YSrECeu8ztuMogmZV5jPfvUC2A7qMVYlIFdJHtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG36vE5Rk5IFpr7MHPNpHVNrYoS5shscJiH27/fPhwtkczsyAGD
	AIh2tsBDv+WFP55LyvbyM6y5tIH4gf9tug4W4IA177rfXEP3R1fTThqFyr8qn0Vg9sU=
X-Gm-Gg: AZFdTZf3z+Hn+giKp/1Ez/yPtyQQ/xh8YxU9sbKYCSCXLNwBJUdAcfYwYQPrTvOhmo2
	ZeliwIQcDNIjK8kjfxX+UG/mEhVPI2bD4Pw565ETuo9r39GNYTVB6GVYehFph2BnfWqmBmZzd0p
	UemfA3KjjlY9ffweWc4LfNd3tBeeqLN8j8qwjiOpT3OiHqC65DcqVEgSAIubVFwxs68zBIQu4Vm
	evK9X3XiNYiP94uIJEMnrI4u1EjNYj3LBFr0M9AXaPP9T1qq3Qzl0TyGqyrkv+Z6ASjT2AIgf68
	mUcixVgZPWkUU+ow8n4DYQNt5YVruTIuZxZboMMPxqePnz+JfpxNB5Yy0q8anGnjx6Z0lR2BaoW
	CcU1XiNTLTGbN/asgcMp9Vkh3cNtMen2hkx5hi8BOuOie60DsO+wkLBPo8W1vePiB1ubld45dPe
	Yrtql6tUx4cHsqgOFDoSCq0koaSMczW+aLS8hfsgFXJ9yHJ6vDvmApi5aerVeBBvMtPgvCdP8UT
	5Kt7qc8A30geg/lGjLbCMHqKdrdGyLZjvJdZT3iHkzuprLUKV1WvDi6tXLEZPzHy+y/PR4e01Eo
	7SDovYVet3uRvgzInQC9J3TKk2pOscflUwZ82IVBZr/1sfxIC0/sJWPTfklq0xNdmP8tqrj1YA2
	Rv9vKwXl9JaiEfu622JhRvF303Lk=
X-Received: by 2002:a05:7300:2391:b0:389:c2f3:b1c1 with SMTP id 5a478bee46e88-389fc9211a1mr10895493eec.7.1797291317607;
        Mon, 14 Dec 2026 15:35:17 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:16 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v7 10/12] MAINTAINERS: amt: cover the amt headers and selftests
Date: Mon, 14 Dec 2026 23:34:52 +0000
Message-ID: <20261214233455.666983-11-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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

The AMT entry lists only drivers/net/amt.c, so get_maintainer.pl finds
no AMT maintainer for include/net/amt.h, include/uapi/linux/amt.h or
tools/testing/selftests/net/amt.sh. Add the headers, and a glob for
amt.sh and the new amt_*.sh scripts.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf09..deaa85000 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1505,6 +1505,9 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git
 F:	drivers/net/amt.c
+F:	include/net/amt.h
+F:	include/uapi/linux/amt.h
+F:	tools/testing/selftests/net/amt*.sh
 
 ANALOG DEVICES INC AD3530R DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
