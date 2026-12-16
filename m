Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461533;
	b=D/QqDA4oU4Ka4Lzg+lTlbpS/+raXV5V5zSoOmFJJ2echYtqctSAv3VTmO03OULjJ+hay
	 Om4fnL1oHvDYYqCiMCj53A5wKqBnZJgHhOvMbpwZoPx2pFRvUt5hEPNPbU5jlo20xyOQs
	 QmVfm2/+YHItzCVhRTw2GMou+EkGqGCKxGvkek/l+bMVAqm+vvZdSJk/nGsbAkN9B/jco
	 7uTzPPpX6MPjqoxlZFUqVSe5cNzuMMoBiIqIjEJgccWcFBuYzdbM6kq3kq2IY8UfF/BEu
	 TVYaWZ6p528Oc4tkytISDdbZ9IlTFWmZod6RGe85Fi2JPxF7IUpraeWYRrD0QRY2eQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=IcWWfm2Ajo7BVhtLwSBUdaR7Ag6yDNftpNdTUqZCsmg=;
	b=3SDm4H6XjXAxTibTOHX6zqnKQHg3LTWizTrUuZDZBliUnHo7+wL/wUllFpyY7rDQHIxP
	 VLD3LenJcKLcd+W7eEb7TMLPAj/EKt53MUhluxuMVThSw8ioay2cPGEdZdnVIvisdiVsJ
	 J4RVlECyxIlwVdfmuKunfS165DTfRehatoUZ32gG90n7OnC3Hhgv2AwcvJB8tp1UjpDNo
	 6kckNZio6vz3H8onPFtbvLE4nxlHYOx3zl9D1AyPeJFd7sq68m1amQi6Zd0mJ5g9XCJtN
	 pV0iN0Nl3YXeqLOFKAJjjSL1NLs2uXEvBIgjBvrrgMOketOS74caMUGN1ro4i3ENvrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p6MsgCH+;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6074A606A322
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 22:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6074A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p6MsgCH+
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dafa1ce6so833866d6.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 14:52:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461532; x=1798066332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IcWWfm2Ajo7BVhtLwSBUdaR7Ag6yDNftpNdTUqZCsmg=;
        b=p6MsgCH+eRfJLSGM2bPhHaAbPuKh0OAk/4O4bLQD//OuRu3LoM4lkv04MxQaxLKflF
         XVcXFdafmt7U/lX7YKN5dJh8PSCxlx3S5OAGMUk/zpmIFsOm/GXrm4PvqCUFWWjPOrs+
         90wDTrCGIG/PJF7S+aMEY3lejd8opmVytAYu/HJ3kI2LgKnO53d59vba1QWbOnIRxY7J
         +F7fUhHGTtIC6MbaSr9HwQY0Wt6DvbWp2e27N4UhKQlaYYAace1CVMWaDZcCHQ6hd1iw
         EckwRsqVAqSGY/wT8ldntvCxg0KL6eynhFf9nUXnej/eoP4ZhL7OKcPgbqppIzwe2E0L
         lPtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461532; x=1798066332;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IcWWfm2Ajo7BVhtLwSBUdaR7Ag6yDNftpNdTUqZCsmg=;
        b=p0yXGM+yAgmLFVFfKxSwfYUlt/Vu2Tg4pMMHPFeDdq9YzWTCcgxypaj2nIgECIY56u
         0TK+ZAjuD6ReSY3/RDm2OxgLZKsuN7Vt7vuOz5N8I/mdHSq8xI6eCNL+xa7fTQe3QrNo
         2nHCpHWejSRYcO4sOg0AatuuQ494ilsxuYgUTUd18Zg9skITv2IBzJjYqBeF2tfXmJRD
         1wTwUK0pnSk0zk5QF72Uda51rthPkmB3aI8dulhLpXn3fnObOc9GhHzzxVgl/ALXIwAr
         YyIE2ezsJGfYtKymPlLkNavXhOhurj12+932R+TfoR1Z8IlO8CzE3Fmme/qtkC8L4TPv
         F3fQ==
X-Forwarded-Encrypted: i=1; AL+hErGbJEzG3HLnrHkZn2i3fOXIQW/Lj3asp0tG2nyKj6O9YrAB7auqk9NH2eM1EgkcfXjvgMxC+MrgyDGad6UtgC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uERyXuJUXQsEbG71mlHpMkgw6yuVyXxfF2s/CuI7g5az91LqvhQ
	GXSHFxfMWBwMkqDqiIs2XQjzbjjCpsbSWLT1qpIz8rbQ1TRPDR0AbN0URkQm97H0qDIgS2yQxkJ
	qfy6tQu8c2g==
X-Received: from qvuk1.prod.google.com ([2002:ad4:4501:0:b0:924:3c2f:5cab])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5f4f:0:b0:921:d9d3:8136
 with SMTP id 6a1803df08f44-92451ec7222mr7170346d6.44.1797461531898; Wed, 16
 Dec 2026 14:52:11 -0800 (PST)
Date: Wed, 16 Dec 2026 17:52:10 -0500
In-Reply-To: <00de570b-a087-4a6a-b2c0-140f2096b586@redhat.com>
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
 <20261215095452.3030986-5-poros@redhat.com> <willemb.29c24fa1ebc7f@google.com>
 <00de570b-a087-4a6a-b2c0-140f2096b586@redhat.com>
Message-ID: <willemb.3702547b7573@google.com>
Subject: Re: [PATCH net-next v7 00/14] dpll: add a simulated DPLL device driver
From: Willem de Bruijn <willemb@google.com>
To: Ivan Vecera <ivecera@redhat.com>, Willem de Bruijn <willemb@google.com>, Petr Oros <poros@redhat.com>
Cc: netdev@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Jani Nikula <jani.nikula@intel.com>, 
	Vadim Fedorenko <vadim.fedorenko@linux.dev>, 
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, Jiri Pirko <jiri@resnulli.us>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Ivan Vecera wrote:
> On 12/16/26 02:32, Willem de Bruijn wrote:
> > Petr Oros wrote:
> >> On Mon, 14 Dec 2026 19:55:52 -0500, Willem de Bruijn wrote:
> >>> Please address or rebut Sashiko's unanswered findings, in
> >>> particular the High-severity built-in device collision in
> >>> dpll_device_get() (patch 1/14), the THIS_MODULE dpll_priv type confus=
ion
> >>> (patch 7/14), and the configfs cleanup races in patches 2/14 and 13/1=
4.
> >>
> >> They are answered now, each in reply to its review mail.
> >>
> >> The findings on patches 1 and 7 are one, two built-in drivers with the
> >> same clock id share a dpll_device. I ran it and it does happen. It
> >> comes from the key of the DPLL core though, and a clock id set by
> >> userspace is in the tree already, zl3073x has a devlink parameter for
> >> it. It needs root writing the clock id of another device on purpose. I
> >> would leave the series as it is.
> >=20
> > The only concern with this is that until now this requires two hardware
> > devices, while this series opens it up to pure software. And with that
> > no doubt to syzkaller reports.
> >=20
> > LLM analysis:
> >    Because dpllsim lets userspace pick any clock_id in configfs with ze=
ro
> >    hardware=E2=80=94and Petr's follow-up adds a second built-in-capable=
 driver
> >    (netdevsim DPLL) that also takes userspace clock_ids=E2=80=94any bui=
lt-in kernel
> >    (monolithic builds, allyesconfig, syzbot) can hit this collision
> >    trivially. Fixing dpll_core to match owners by KBUILD_MODNAME (which=
 is
> >    always distinct even when =3Dy, e.g. "dpllsim" vs "zl3073x" vs "ice"=
)
> >    eliminates the bug across all DPLL drivers; adding depends on m to
> >    DPLLSIM avoids it for dpllsim alone in one line.
> >  =20
> >    A 1-line change matching other in-tree test/stub drivers (I2C_STUB,
> >    SPI_LOOPBACK_TEST, TEST_ASYNC_DRIVER_PROBE)
> >=20
> > I'm not opposed to a small follow-up to avoid a full respin just for th=
is.
> > WDYT?
> >=20
> >> The two in the selftests are windows I keep. On patch 2 the order the
> >> review suggests has a window of its own, in which a signal leaves a
> >> device of the run behind, I tried both orders. On patch 13 the removal
> >> by name is there for a killed worker, which cannot report what it
> >> created.
> >>
> >>> Has this series received feedback from DPLL maintainers yet?
> >>
> >> Yes. Jiri Pirko asked on v1 why configfs and not debugfs, and gave an
> >> Acked-by for the set on v2 [1]. Ivan Vecera reviewed v2, v3 and v5, an=
d
> >> over those versions every patch got his Reviewed-by. I dropped the tag=
s
> >> again from each patch that the AI review rounds changed afterwards, so
> >> v7 carries only his Reviewed-by on patches 5, 7 and 9. Vadim and
> >> Arkadiusz have not commented so far.
> >=20
> > DPLL maintainers: since we're not at v7, a re-review would be
> > valuable.
>=20
> Will do it... although I'm only official reviewer (not maintainer).
>=20
> Ivan

Thanks Ivan!=20


