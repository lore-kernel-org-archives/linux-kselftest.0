Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711448;
	b=DTeN75nFEBzufIwamE7qrJXnvlnRNMTqmj8iRp21BO++XXqUGDM8xnA3WoIXLyi4ichW
	 GO3dsMFP2di/fMFX8E8JycBh/qunFOZfwPU8liKfflRKJr0GIUW+uQfyRaj8sNEpiciWp
	 myiLqLo2jrEZJHD95dOnwwGCk7TjCnOnHu3VyEqH78vGy6Z/+OqcTuWZnSH5R9dmbfh9H
	 DWtlKVxGm6lFxy5XOSqnDUQWzYYPYquBxtrK/GQjYlYzf62Nr4N/rSu2lU4pqhHrSNCyB
	 L40Qn6SSIoGFCnRvA6mz3ruzRG+lPqLSptLk6NmeTVy9xfJkROmjys/NXGfPurekV/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
	b=k7o67sXLDGYVceoD2AuDmfYGeQzA+O5wrniKWmJKNJvjXI2QyjWXTytkFw+wmAl8BhBV
	 WKlYGdDGI6DnK0ZGa8itsx9eFL+qDcFp5MhNQ6i7Y17+mDQRoLtK7rZ9dV0clY4kSbBHJ
	 aKENX/s05jSfO4JaemXS9H/oV/tMGZ1gKW8NQS18UBr2K8uD4nJJRfcdoz5OTeJEWSxHP
	 /QnIsFe6oBaa7UqxS9lnYSXqoJm1F6r+lAJynf4R4DPyoH8EvcK2K8EHW5s65cIgA+bJ2
	 styhOvNpn+rjd2bR7fLiTsfmRQtOm46usSErgmTyIWdlRZ1Hd5t3OK4OTW/Yu+GduHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuFABrtt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6233D606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 06:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6233D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuFABrtt
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f0253fb411so1069936e0c.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 22:30:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711447; cv=none;
        d=google.com; s=arc-20260327;
        b=AUSUiE8Rwjq0AVXehedzctvmTrT89MjajmLpxfZhD8u5qL7cqAZyBnTgxUw0SBlaas
         9oHVCq6RhroEgE7EjBcVMy8dkvSYvmKXaKszbtkMrXWILqhzHv+0dQL0yJjuIZPIvvht
         HPNDG6HkiCmMhbCUbnQmz1SbZoSBHGStF8rSisCBiGR/blvnuDvEFB2isewzoAjroY9w
         Ky2+JdEVqW7sftzpeyaUKAnKyGMhZ9KUIWp70WefrU2evEOyApR/vMwXIpAgkl/HqIr0
         z0eBUotIgA2C4ILvvaHpdjStvQE8Af//sXcIPB3OW3+12LxsBDcjPVxXgY5yfz5ZqTR9
         ocsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        fh=ob5QM7anxIyvDTBpQcAvij2BVaXmg1G/7nJVbFYj2Ms=;
        b=OzIXqJweU+nQLL0Lwn8GjNzGwNA+wQfdwdl11vbj8cBzL7HGYmNX4KzRZrK1pvEtCc
         5rqfYPH0KxGBHkDO/Q1xKwI4u4oVICgsgdVLMKbuxgL5cJVmDDWIhXpBZoft0Z0+jgVx
         H2J13b9hL1gPMNxw/RnIeRzAHIUaFlpKSIdVAj+cgdwdwpKi3N+M3i35G5JZQdhqk77q
         b1dT42BIQqUZvEVBpBe30QUFKhswEs33rvWQxm/LB4ZDjFrsQfif1J0IXC9XnZGyP4Xk
         b8XosUI1qAOG8iSFfmguP6qoEf0ERgAi4OOHsuEakDSr0+4NI/AZ8uMdRXvebaBtwnT+
         /Apg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711447; x=1797316247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=QuFABrttpbDnmCN0+weQ5KKalgC+jX9n/qT3NZcyRI1fjTtd3uDzEOXSI+zv+6eRlt
         MErv9KczJlCs9PIdmJXb2+aDAsh8XTXA937ncsdnxrZFtxC2FkgQsxbgvFebOBSLTGpv
         aBJS5qBHetiPd4O7YOoa4j4hceg08Ua4Af9XHV/8+M5Mtzzi/BimskiHikUiRfhR1JpO
         U3J1FXIhR2GQBbrI7yHkdXVi2N1Aw0HXiAa/7N4982JO4tboS7MV/Znb4VDAPRetOoks
         W8H4rDB+t0qlmMiZtPa6siT0onRboxqbmgqSi53pGYC7asRPT7SeB9EbFr793VtW58KU
         hukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711447; x=1797316247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=hc/srDLqXUrik5vxUSW5l/l1ASU1WZbuuRfXp77cdf6pTgmXvrYSIguX6KvCSBvIN6
         5z2BN9xO+598ruVfjtuuwBOM5vbCqzqx+ahelUzOiHDJPUdCfxScI+vDxYGSthqCLGP7
         Q11yv1lnx64iCw3HMp+SO0UrxFwoBnJY2E1MiYEOokdqc9jFScB2yR3mAUAjHbZSGLqe
         cSajDvwc7XL1EFQcBgDTjfyQgFL0kK7Ga1ia3L2iDDkn/Az/7XN2y0B7tOvoMYHvtfJ7
         Fu7Zar+7FOCutjoADeGPXD7jzYE45pPdnAgRwxqrwV97qtN9b5FF1bDHtHcEYJjPC1SS
         9SvQ==
X-Forwarded-Encrypted: i=1; AL+hErGd1wVyp+xxfzqaFWvowh9qDRHnS0zEubNGg8RD26egXFfalz/oa0ZcRsTcNGt5YpaLtN15Wb+1ODrXPlfRPPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGIGO70fR7lRhynB6ryx/5EgjinNvnZgyfef9s2D9ArwBNxDL7
	evNcrZNfe6jWgSNVl3YJI87gaipkc4F1CW3FzWJsssK8oJK4L7zIyJkEuEJy8+PP5mp5FK2e6Gr
	Sy3YWgAtnT3LqTiFwK92V7rKHsMpFJYo=
X-Gm-Gg: AZFdTZeMjYUoNbE17EZvlp1hByBBBRTJ9I9811FUNnVYHifv0LzSW3ZJSCYP2iuWCCt
	VisgWlVj9Dm0P9DLdhrdhmrIy/h7xv8z/4EzJ0CyJ4aSBTGd/76WQpQdlgBmNDtw4+ALFWELqz4
	+BeNJgMaoLpjKmSy3+RVnszXHzvwkZ+bZm+ITjQI5s6gMHlFfZ3Zo2jY+iS8oqqhUc8wBPQxk+w
	Iqscz9jM/tQYJL0UMFrO1N4L+vgPnWH48UVIQMzr7JdkjP4ZgSAZx+EEy8TZILOeHoBadVmGacu
	+AffeV2Laef2+OFKmLLFnv62O/ekZq/qAoZp2DHd5SRDPiGARbPln0kulOZC+CrStuPBIxgyzje
	+YQF+YP67nHwfbKCdKyZva2v58GlhqziaqOgRaR0qslb+ZG1v3lg+e/NSTxZc5rTDZ25MVC/3PT
	TIP6THGDwLQhKNfsVsCmnt07FtSwEJJy+jECdo0laNNk0D0ANKGa4pUlsuMFRGValZh8g+5Y7Vu
	sLLZqKdkGmrGkFAbhiNvU5lxlPoyzM=
X-Received: by 2002:a05:6122:c9c:b0:5f0:452a:7a1d with SMTP id
 71dfb90a1353d-5f0452a7ebbmr2426918e0c.14.1796711446432; Mon, 07 Dec 2026
 22:30:46 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk> <2026120809-stubble-disloyal-f8c7@gregkh>
In-Reply-To: <2026120809-stubble-disloyal-f8c7@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 7 Dec 2026 23:30:35 -0700
X-Gm-Features: Aa3M54ogFNg04RELarvMFds4n8o15eY4qxNSdKRLr5VmeH1q-mSoboPSuLYzlTg
Message-ID: <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, David Heidelberg <david@ixit.cz>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > Hi,
> >
> > ttys have no way of being told that a single read or write shouldn't
> > block. IOCB_NOWAIT is never looked at, and the files don't set
> > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> > io-wq or issues it inline once poll says the tty is ready, where it can
> > then sleep in io_uring_enter().
> >
> > Patches 1-2 are prep. The line discipline read and write ops get the
> > kiocb rather than the file, and the read op becomes an iov_iter based
> > one, which gets rid of the 64 byte bounce loop and the cookie
> > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> > failing a nowait write with -EINTR because io_uring task work is
> > pending, and patch 6 adds a selftest for the io_uring case.
> >
> > One behavior change to note from patch 2: with VMIN above 64, a
> > non-canonical read no longer returns after the first 64 bytes.
>
> So the goal here is to use io_uring for tty connections?  While that is
> cool, who actually needs this?  Are people doing lots of tty connections
> that they care about the overhead of a normal read/write?

We run systems with configurations such as 3 uarts running at 12M baud.

Would this help with that sort of use case?

> Ok, as I write this, I guess cell modems would care as that's how cpus
> are tied to them for network data, but even then, the overall speeds
> seem quite low to require io_uring.
>
> Anyway, sashiko turned up a few issues, if you want to address them?
>
> thanks,
>
> greg k-h
>
