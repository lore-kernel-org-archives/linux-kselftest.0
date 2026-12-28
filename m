Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467891;
	b=ncoyxQW0ttAPD/TVYDl8fneHAIDuxqRae+q9+p9HX7ZrF5rh5duFY6LXuOMPfhUnE6wn
	 pQ8HWCamOTJmdTQqbi3cGNyjb1F19ndZ5R26sW2zjyBj+opKenhY6Lr/MZ0XjI3CwOTwV
	 JDJgRiA96voo6seuzELx98ue0Jtp26M0/cDVohjtS/ITE3DcIGn2QbaOcirXvm6nslucR
	 wMge/gnLl+6kJ1pabKK/pejKlY2ghtcpE+LirI3osF2Y4V8f5EjtKYszcIgJmVBLaosNK
	 ldFkdNFRf7xGKeqs9qz7EeMXdc2Hoc6IIAb9wgHiPh4fp1YKxG+gt+6hhFQFxeMCRlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vb2LdpHAqBO57dchDavYDE5wZtVj4PQi0bSCsSypgus=;
	b=K2jl3e0W6oICZQ/7yiTwQ8dY85giQ5mtkD1zoHu/OydfHWAFIhAJkcucvbQfQlreL40P
	 +t1OXon4KOx5F+YV9aKQwCP0mTX73RGsP5+o9Z30mY600vldkubjYlItCPZ2nozFvhrki
	 tjxPw+zulhPGI9ThcwFod30yfZFybiof17q21agN3Rl6fmHQgHaE2+ltlMV/2cZ986fgO
	 +evjKK7NPwWvvvf4jK/twT0xUCr/WWUD+j4G7Q2nHKqzcefHdI029pZkD/dfTAe/br7NH
	 hk9e8bCvfI9KPMkLXa+QkRbldNKF6OPlKjSjmjDHPYPfG+DAOVAMp6juzvR5s51P3Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vuqhyU3H;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E022606A6A6
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 14:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E022606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vuqhyU3H
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ca0025c1so830906566b.0
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 06:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467889; x=1799072689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vb2LdpHAqBO57dchDavYDE5wZtVj4PQi0bSCsSypgus=;
        b=vuqhyU3HM5SZY0VY7b2aZ4JISz1zo2Mo/Fmx5JYq9FDWhpHwuObKvcTAd5s+rF+vqK
         dxji5mA8RCtUd/v15FjPGqHdVUkluIG+EHldL0+ZYKhv/vxwPDAKgcfa1SIx4p76uTdP
         cBe0+U8+3Jr9aqE75MykmdX0owCSjksTW1Y59OqPISVYbPVCXACTWTvnD8ljclW0QGmz
         ijfYaoXyunFPIRtfAXDqHeSdLez4dudR+mFAzvBejEDWfn9T+JnWYbpM/y8OAsk8o7qy
         nFtaHcjTg7o41TLm8HztcWkczzTHnKfGOgPzeRzmwnaCjIsE5E40J/MVsx+kS1AnYqBX
         2ygA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467889; x=1799072689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vb2LdpHAqBO57dchDavYDE5wZtVj4PQi0bSCsSypgus=;
        b=vlNXd1bE+sq8zIiht3HVM0Tis70+SC2w/fSLw77pwK5xSzyNikth4ZJqV69BMwmuTi
         xC1QPTqxpw0Mcy9xOdKRHAtAHbua+yoVAHRRyn845n6bTOshxzjvCRENgOX+Tg70f28n
         ps6+ZwaLxgDi9+yt8F99vdS1HHI2F1cLMjjzcF1cEDfME8xrkrYar961KD32NS4UrnWN
         ZT+Wz8fM/3zRWPjOv4rs1EmYFtvM+cu4c8XMqA5zuqUXkAepScumCwclS5G1a0AQcEaO
         x3zG16MA/rmgArLH3ToBn2nOeyzgAo3TQ0S6aAi3OJdL0mTjh0t2TiVpzpJmpymnkOME
         IOiA==
X-Forwarded-Encrypted: i=1; AL+hErFnEjQuw41VP11cluDM0ETRg0J4bRPjaPI2g3vqvjz1XxS5zYRnkoIX20hRX00zcWI4lE/KN+w0xV2KuakvkZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvK2Wi/UVVr2AHzSZAn1xy7EKJXbYfUydNqBsOT40ZaWJZRPhT
	Mz7a61b8Lrd2ti47Xnk2tPUEHWqBUmL4+sDZaJiGmp7eCxwFTM/anWkWB1vHfGyMdQ==
X-Gm-Gg: AZFdTZfzgNy2trnij38HFV5VxUplyfyizjsvu/nwVeQwcySlqcDkbQ715jNtxZy2Oou
	8ryUpmyOOZ33kxYIgzGzkc1xYXlyysntvg0kgZlvNeJ5Z9/6meg3LjG5kmHvsL275EFwPsgQeS8
	UpQk59bBzQ2zcEez6JljBMOfP26Np03Q0gDJ1D9vR2MHn6TOFF9Durnkn1/aeeH312T+gEd/dt8
	kgYwEtVqLryGQKoLngPk8x1w5FI6SDF7XD/TMgbWmbOR0S72Aiq3AbgcskeM6jsWfu2AmKE0D39
	qsT7aqCVlLIkre+aBWQBnwh64C7dtukwtMC93PImILiTeSnqA6LEeLx5vR9qi9tsvztG+1pOiaS
	N7MVeWKttGpqHJBlI8u+3pC6cMq+b60t83Y2cb3h+ZQOZV7nuXDWk1w7e4LQ+1dr5uIaagSm/Gt
	AH89T0juaUDI5MytNgrX4ZoRegFKqaq8i1+GbxwNUnC9qSjsFiIRxjXPnMJ5vYMF+Lj7p5W4iAr
	b46n8bfVsnYEAH3lJ77/x+myORDCJPSWcl9GuFtbYFn7bFYYijyVCN3wcHkawYM3o6WZJTBN0FF
	WtzACnxWTXEL5bo2fbDMpH0ZM8UTrwVdJs1wWaR91J9Ub87MXmTyp89pVgV2kmb5nl9exMZgySA
	RML830SLkTXF2niA2kEPdU2CZtli2UP3ZKTbRtcT/T61GlvUifDstWk+et61nH5yQOgbZch9HWU
	lLhknUi3tOy/JAY83SSm4m9CA2nv22sjh3HVU995rQS/nAHQnQUZ0WeWdIDaiO2lrkkbRQTGeHQ
	tYWDAN97mjnMDtZEScXUce7KyMvKC8rMaEvhIcdMaAEXj9rRAUiOXdrq/BB1XBSgdA9Fj5Tg69o
	Qv153Tv/U0HT9kiYT2az8M125fnqW9CLIl5lPr/u6QNjlQxZ/r6g50syH6bsUSI=
X-Received: by 2002:a17:907:3fa6:b0:c55:71c3:b7a5 with SMTP id a640c23a62f3a-c59ea81af16mr1354853866b.32.1798467888669;
        Mon, 28 Dec 2026 06:24:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:47 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Sanghyun Park <z2ad0nam@gmail.com>,
	Antony Antony <antony@phenome.org>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v4 2/3] xfrm: do not take a decapsulated packet for an encapsulated one
Date: Mon, 28 Dec 2026 15:24:40 +0100
Message-ID: <fd6a8d88ffa3fd810e4d8df31b6edb3ea8930e54.1798466595.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798466594.git.julius@bairaktaris.de>
References: <cover.1798466594.git.julius@bairaktaris.de>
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

A tunnel that decapsulates a packet clears skb->encapsulation and leaves
skb->inner_protocol set. When a GSO packet is then forwarded into a
tunnel mode SA with ESP offload, xfrm_output() takes it for a packet that
is still encapsulated and segments it before ESP. Each segment then goes
through the transform and the stack on its own.

Clear inner_protocol of a packet that is not encapsulated.

The bug was found by an AI code review agent and confirmed in QEMU on an
unmodified kernel with the VXLAN cases of the selftest that this series
extends, with which the fix was tested as well.

Fixes: a204aef9fd77 ("xfrm: call xfrm_output_gso when inner_protocol is set in xfrm_output")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4: new in this series, before part of
https://lore.kernel.org/netdev/20261218102241.3268842-3-julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 3a0e8ab44b388..2a5c3a853c8a8 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -812,6 +812,9 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 		sp->xvec[sp->len++] = x;
 		xfrm_state_hold(x);
 
+		/* A removed tunnel leaves inner_protocol set. */
+		if (!skb->encapsulation)
+			skb->inner_protocol = 0;
 		xfrm_get_inner_ipproto(skb, x);
 		skb->encapsulation = 1;
 
-- 
2.53.0

