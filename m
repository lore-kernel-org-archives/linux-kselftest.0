Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384781;
	b=h1KA5++2ISMWFr5zKj00yUHXUaC8qFVsZiLpWGQD7SWAypbnT24FyyY7aOG1wPX4cLe3
	 1JelXY35PAGZMDmXQfas8AJv8rcmFEcQLpFvur7MAALpNv195pgix2ofC4lepL1iinyyy
	 D7cvINXp3UQReFnNP+aim/1+TzSED0JqOX23NAem4YHL/K7ckwfgHUSGPvq9hh0shaSRc
	 zXbKlYnUZnb9cHguv1bxtdir50136pSEKpiUAxcPjVW9267Zl4qiktkM0QeGxvTtB4Uwc
	 gQa4c1emRWC4bvuNw+zPawYi3fw5vYs56Wsb2pt9XmQ13Rx0zUNYQlIoZtpoBvboApw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=MmgKJglN/b5SMUqJwTAwKRR49GSzaEJAJfQBXKxTYa4=;
	b=UD5wNbhXCGPrGPD+7MXdIIR5WHJL+GOGCLhP8fYzqLZMA5+xWdzhKMFDFAe58+K2JfKh
	 dzVe+p5f+NUPcO5DGA824tmNEEn+NkKOaXLreiuRGBrIX3jOLLDPjDyeEpNUH3d0gzOWB
	 pjkBKTtS5EBWouaVLJRtDu717owgLM5+NzQhQ0ufMmXrZokVGe6Rnb2qWJKG9ZnlNZwcz
	 gfEqsya0cgrYgV35hcTv4Zr9tbPjXXvRdFhjZnDcawKcY1WCB5/Ztwv4zUGg7cRnOPN/f
	 0wCS+zwgTiSQiTp8bZbIQl1nENFFj4akRYWCtZBqkd05Tiie2CGdlsSDXqLBd8bHBqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="dTArA/lP";
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE1A606A321
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 01:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE1A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dTArA/lP
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd642509so35663606d6.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 17:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797384780; x=1797989580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MmgKJglN/b5SMUqJwTAwKRR49GSzaEJAJfQBXKxTYa4=;
        b=dTArA/lPqU83Bje+Fv+HciQ4kUBWSZQBN51JR15INJtwoaGRMOzMFdd5k2KlwA0fWA
         CLR2MzuQiX8NRlhEMCoHIBP++5qx2TRPNUmQRMcsHp4Tc5oXiw3BZzNNt5fTfbLwSRmd
         DWvXzNCTSBqqUca8n96BD+OuSlx8nPA4QWDMEFtD2aUr55+q3tMsnjoPgx+xyqb1wV2p
         27WmIwqdQ44ry8mJ52Vc7PjItmrIxNAEBAB0Ye0ZE6hgw4i9e5HYsLcT05B1geCna9pk
         V+LNF28zyQDtnuiCTZPAw/yXWBqwRaLZaGmXO+HNvWmRHH+oWYpminXhOqsz36M9Nzvz
         wKkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797384780; x=1797989580;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MmgKJglN/b5SMUqJwTAwKRR49GSzaEJAJfQBXKxTYa4=;
        b=NYJSG4o85qp2oSUXDA+Oqh4ZOC45nJgwjhrdAvB0StSoYauLtBG8ehiA+9uYm3p8Rf
         BtojVXT2MDXv4uK9mfJjtHjgsIh+1cCIFU0s5qmFopn1z9uWbQ+8O08+lyHCRo9J9gop
         YoeulXmTfpwGPbuk2KPwKgerJwjtIKyGYxQlj+GzSqAYPe9x1ZyKRQYFb5LWwi7TNHIp
         MLHsU6YVn+cLidBdmiZRSY4WbzKpDJy+pZ7FVDgcfJZpCHkp6w8Xq4FTtOQCopERzBdx
         6s281v8t6feL5a7kxqayEyKX5BGKlXdCPFKfKaQhvdtGfN5ShCGSGMn8OyVn/cdJ10ZM
         UovQ==
X-Forwarded-Encrypted: i=1; AL+hErHSXH+PhpPcK7IWb78rxYFspUMDdGdDikHhkyoaQ9G1VtpC4VdwY7z7++EotI3S6+iHfzFnVsvBlC9tZXIO4vE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd2ccgZDgIl8ZvSacSixqD6zfQtcaZDtII6IAAktKZ5JBPmuJD
	B2rT/A40a80vhIXPl1CuwM24RZDE2Jfkce54SaqigYzA23SD3xIzS8UOagvDbqAa4z8bZ8fh8KF
	0Wb12YGDNFA==
X-Received: from qvbgw1.prod.google.com ([2002:a05:6214:f01:b0:921:3237:5413])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:402:b0:923:b12d:5b93
 with SMTP id 6a1803df08f44-924368af928mr19102866d6.53.1797384779544; Tue, 15
 Dec 2026 17:32:59 -0800 (PST)
Date: Tue, 15 Dec 2026 20:32:58 -0500
In-Reply-To: <20261215095452.3030986-5-poros@redhat.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207120849.1074905-1-poros@redhat.com> <willemb.22ba7af449c65@google.com>
 <20261215095452.3030986-5-poros@redhat.com>
Message-ID: <willemb.29c24fa1ebc7f@google.com>
Subject: Re: [PATCH net-next v7 00/14] dpll: add a simulated DPLL device driver
From: Willem de Bruijn <willemb@google.com>
To: Petr Oros <poros@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Jani Nikula <jani.nikula@intel.com>, Vadim Fedorenko <vadim.fedorenko@linux.dev>, 
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, Jiri Pirko <jiri@resnulli.us>, 
	Ivan Vecera <ivecera@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Petr Oros wrote:
> On Mon, 14 Dec 2026 19:55:52 -0500, Willem de Bruijn wrote:
> > Please address or rebut Sashiko's unanswered findings, in
> > particular the High-severity built-in device collision in
> > dpll_device_get() (patch 1/14), the THIS_MODULE dpll_priv type confusio=
n
> > (patch 7/14), and the configfs cleanup races in patches 2/14 and 13/14.
>=20
> They are answered now, each in reply to its review mail.
>=20
> The findings on patches 1 and 7 are one, two built-in drivers with the
> same clock id share a dpll_device. I ran it and it does happen. It
> comes from the key of the DPLL core though, and a clock id set by
> userspace is in the tree already, zl3073x has a devlink parameter for
> it. It needs root writing the clock id of another device on purpose. I
> would leave the series as it is.

The only concern with this is that until now this requires two hardware
devices, while this series opens it up to pure software. And with that
no doubt to syzkaller reports.

LLM analysis:
  Because dpllsim lets userspace pick any clock_id in configfs with zero
  hardware=E2=80=94and Petr's follow-up adds a second built-in-capable driv=
er
  (netdevsim DPLL) that also takes userspace clock_ids=E2=80=94any built-in=
 kernel
  (monolithic builds, allyesconfig, syzbot) can hit this collision
  trivially. Fixing dpll_core to match owners by KBUILD_MODNAME (which is
  always distinct even when =3Dy, e.g. "dpllsim" vs "zl3073x" vs "ice")
  eliminates the bug across all DPLL drivers; adding depends on m to
  DPLLSIM avoids it for dpllsim alone in one line.
=20
  A 1-line change matching other in-tree test/stub drivers (I2C_STUB,
  SPI_LOOPBACK_TEST, TEST_ASYNC_DRIVER_PROBE)

I'm not opposed to a small follow-up to avoid a full respin just for this.
WDYT?

> The two in the selftests are windows I keep. On patch 2 the order the
> review suggests has a window of its own, in which a signal leaves a
> device of the run behind, I tried both orders. On patch 13 the removal
> by name is there for a killed worker, which cannot report what it
> created.
>=20
> > Has this series received feedback from DPLL maintainers yet?
>=20
> Yes. Jiri Pirko asked on v1 why configfs and not debugfs, and gave an
> Acked-by for the set on v2 [1]. Ivan Vecera reviewed v2, v3 and v5, and
> over those versions every patch got his Reviewed-by. I dropped the tags
> again from each patch that the AI review rounds changed afterwards, so
> v7 carries only his Reviewed-by on patches 5, 7 and 9. Vadim and
> Arkadiusz have not commented so far.

DPLL maintainers: since we're not at v7, a re-review would be
valuable.
