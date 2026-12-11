Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961521;
	b=qzpZncWJAqMm7ZcP1uYor0uG2zmXFsn+HdKV7YIaVugn94STi9k8GzX4SG6MlxRF6Q/H
	 ZXMsO5z+0yazHkWpI9JHSVyX4TFz7SM5fYia8j9g2RPjRDnZK1Pd7IApSh1ot1yHbrRcx
	 wywuQyN2Rj/jICBK1hPgcXdKiglYo2cTemor8AZq7YbteR2jS9tQzZGUOtQqKQ7ND/WQE
	 zIYHiPOIH/UhB90SMNQlWtJ+ggMLB7ljQLDOGHZ9DFNy+XPFAEMGXFt+1URCRw42K/wTd
	 H17hKWxG18Bw/e1gSgLR8bZP+mo8+5KC0LNVruJZ1SaMRP0e+up9AmAxK7gp6f5wd5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=8GtG0myY/Lxwy4cJRe8uJdGigtgYa6Hi4gLQlZfmZ5k=;
	b=emFOrMshrV5lOrT/2jZ0S/eViMG2QjPqRYjLcWJaQ4YL3/WFDMDmTs/NqYaGDw/o0PQU
	 1O7+EokpF9kshhJk4ubaQbGBli4ZcU7w4GmVClO/PFMr+S/egrycZIV3dDhlWzOTkkmxO
	 0xCAl2gw8o0qAvSDKnK2a804Y3kYFEB++Rexq0e8C91sjvF5bLEkufIyj709BgIOqyj6Y
	 ubugFjXRjmQAeE5O0slcp2IMbWCOmgpYa8+vMpMiSMhByqBPgt7wdQavP0YNpzMCv220t
	 YFlxzH2JtCrUD6fuRF62D/9RCCNytRtI2vjuCnc6LTzYVV0UOrbNx6UdOz3iuvz/5sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQr0npFo;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0AB606A335
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 03:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0AB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQr0npFo
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso273109e87.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 19:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961520; x=1797566320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GtG0myY/Lxwy4cJRe8uJdGigtgYa6Hi4gLQlZfmZ5k=;
        b=DQr0npFoe6qRZqAj3TxCRo35W/WvVCzdlYxzc/oAkFE4qKqXs0iVdfhKfV0H40dwDH
         /rSAxhQXQADrC36VRhoXWZqqTXn1cNYns10zocFkmTNVHavLpgS0EuVVAot1aLa2wjTE
         /3HroKo+8gu+Tn1DnlGiFMy6wbCMhEfj/dpXw22c5o6m40dVqC91NlmcS4JD9EleRjIw
         zVDreWaAHoLCZ8Ycvmou75F+xbQ8s79vTw3VFhlvJIyprXk+JveQUMIV+agZRKbvhUvD
         amtWDdT/kRZRc4QOwItI0brCl0MAzCBJdWKnX8NVCBzT93vJ3TXiuHCqZjlP7ar0AJoo
         NsQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961520; x=1797566320;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GtG0myY/Lxwy4cJRe8uJdGigtgYa6Hi4gLQlZfmZ5k=;
        b=sEJTZv7aB5ZuIN6qYO0Iq7RVw0DkrZ7oWYWFNHZahqkczaQ20bn1xjb9sm8p8uga7S
         PD7hudPnT6Dqy8+tcSmZ+TyNiaJCrdFAy53YwIEOpfm2ABna8PyFrQX18G9NFTuX7+d2
         cFYRjpDvx7jR8MP3biEH/nbaw7miW16/bZV++WWd0X+TarXwitG7rYm0lIFKArSzdkWg
         MeIuHDgOMJrSsTGQL2uJerAw/GRJMLdBoSbbSuObnNI7ITPDffpCsDvJZNJr+0jPQvrM
         IQtRiFg2Iid/oH58Zlv0u1WWe9OW6dVNTm5aWI6BdJszZzlZx8npoF3j25VyQy7Pv2uE
         +C3Q==
X-Forwarded-Encrypted: i=1; AL+hErFEMWParnI2a3o5aElA3+n+qkxykaKWZCX9g6RDeUQxDSRZ6JRpu3vL0Ne8Qb7zw282MbR1Jb7T/XUmhQpoZzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGv0r0FoaoMrNJ6QcalHFiVPzwaw94P6P5Vnj64X5kpqpRNyf1
	e51k+9vJfs4wu7cTJJdm284EaYeiKA5LzUccSWMufAnKkJR0cKOEA4jE
X-Gm-Gg: AZFdTZd4PjTqQWLLl6hwJt0dqvc/fidAcNZmVOlyZ4sPM8rOsdAW1dJ96XxtUI3bS/Z
	PP03oYBNVpXqjkwxG2N0aQrSVdQ4f3vchFfsvFJffeB6dqLtZ7L+Inn0tyiloCY1vQ4UPjxdVrk
	oCPpffLliD41Q2VXRexrTG+AOBM74jeFn6T93gHAF9DcY+ZMYadY3x0vQoye0+Ek7Dvf1Hid8kw
	7gNZev5WC3hX07qJDO3bEBWb8dH1GVa542VEVl+z1JPYsTRJDALIACHEDsiQvCdPIN8cmY1z5ms
	d2RX35MxnA8x7yS9w9pLsO+HJVRGga0/V3Tvw7trnMoG6Z/h+BmnvHBYgEEmk7rMeCraQgGZXVk
	h9U5mJK//7WAAum+0DvpIEl3Rv0ao7c+OZwJjeqTt4t3QNLP/ZhyocYA+u4YRQJ82PfCPe0JWNB
	IBXu6oUeP5Gxi0xrT5O6E3RgxOF7ktM2WifrX7HuLT0OetFJXUYJP62TBVJkFaGPshzh+bgVpOf
	VlYdjS4U3m+ZYWpUqV4kzRkLCisdrMoMuWZuvZOy4kPXh6MK4iccM5k2dWHFmjCsZU1uOnTgDuw
	HlQ8SpxhPiQJOczoqHQNwS1hodkuzB/kQ2B9t88gYqi11IWUZxDA3/Ml84Ff4h1dRHkFkBYdCA=
	=
X-Received: by 2002:a05:6512:a8a:b0:5c1:ac5a:52e6 with SMTP id 2adb3069b0e04-5c505531fbdmr216511e87.24.1796961519571;
        Thu, 10 Dec 2026 19:58:39 -0800 (PST)
Received: from dau-home-pc.. ([212.35.185.226])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a67e8esm259652e87.84.2026.12.10.19.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:58:39 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v9 4/5] ip6_gre: use the inner protocol for ip6erspan xmit and the MTU floor
Date: Fri, 11 Dec 2026 06:58:36 +0300
Message-ID: <20261211035837.666965-1-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179688482676.3148.4895249083648492773@kernel.org>
References: <20261208033824.215908-5-littlesmilingcloud@gmail.com> <179688482676.3148.4895249083648492773@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

Hi,

> Can the mtu reported back to ip6erspan_tunnel_xmit() be larger than
> what the length check right after this actually accepts?

Yes. I confirmed the mismatch in a VM on net-next d61ae230f2f0 and
on the same base with the full v9 series. With native ip6erspan v1,
underlay MTU 1400 and encaplimit none, both kernels had the following
delivery boundaries for inner IPv4 with DF set and inner IPv6.
The sizes below include the full inner IP header.

                         Largest delivered     First dropped
                         Base       v9         Base       v9
  Untagged               1330       1330        1331       1331
  One 802.1Q tag         1326       1326        1327       1327

The base already advertised 1338 for untagged IPv4 and for IPv6
with and without a tag. Retrying at 1338 produced another ICMP
error advertising the same value. Those cases behaved the same
with v9.

For tagged IPv4, the base sent no ICMPv4 Frag Needed. With v9, the
sender received Frag Needed advertising 1338, and retrying at that
size produced another Frag Needed with the same MTU. So the series
does expose the existing accounting error through the newly selected
IPv4 ICMP path. The measured delivery boundaries stayed the same.

The series establishes consistent inner-header validation and
protocol classification, then uses that classification for the
transmit decisions. The PMTU accounting needs its own correction
for the ERSPAN header and VLAN bytes.

I'll address that calculation in a separate follow-up patch. It
will make the PMTU update, the size check and the value returned
to the sender agree on the available inner IP size. Validation
will include retrying at exactly the advertised MTU and checking
that the packet is delivered.

Thanks,
Anton
