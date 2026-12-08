Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754699;
	b=sSJuRrkFHTFKcSuQ0IVDEq3MIbU+CYqwPX0qi92f10Op+LBbbcOahh6lNmzxnrtjbs4K
	 Qeh95VyUo3P0E8TfYfbzyVGug7zkNOD5TOQnYG0EPFGqdWLXgGSER+q6ezpI1a5t6b335
	 JYPWmAh/R+xSiZO3VZdFI3aSm0dqZIL5BBPVresIesx6L6Z5CSp7bFTcXF6bWAkYm/c0C
	 D+LXe4wJbEdruqqAGhZS9LNjXaUdVI9ClRihPbmvUZEqfCfp4I9HYnLfWjLPEz52lYEOG
	 OmG7POzqUZHSlp3wFur9ehqOgdzcfoqfC8EDnvvxFi84enE8pgQuSMs9t5r5r3WX2Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
	b=Cc6DxW1BaSEZCKXFRh6WOzLenxxUV6Au+msU05FKsfAJkkSvDk49v07+DVtKL3eisvJO
	 KP3x/s2tTeZ4gtnAV4bGlMPa7Q1yhqqGiyAQbjQ5HkvCX1nt5eAuu/iy8ufomlsv3suzT
	 qioKJNI6VioiYg/78izN1lg9qFVIw4xCJtX8fJxT9X/OjveXcVMcfP/4kQd8OTztyaRlR
	 +jJ07Z8816TWWx7sm5ezQK3h0sqpFp/NLDkruw2UgzIsXNLiYzDM0TnAHEB0EpPt0iVH2
	 3j9pk15EHW7aSk1kyoeHhJZDllvuH4T+0uLx/5l321LQ1dqm/6wSXG9XNNT6MU1OELg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMhnRgW+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DCF606A334
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 18:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16DCF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMhnRgW+
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7db1113ab5eso36403137.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 10:31:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754698; cv=none;
        d=google.com; s=arc-20260327;
        b=QA+dMkimqiahiHLObb+wht4ATETadarGoznU/JmSaoQiWce+QYLXmtt/Ar8ROln5FI
         qp3NxT69LeHBpGILLucYzkaVoJtodjDJDlzyLAd16757/2MRqYYYn9lmO/G62USYo3ns
         wXpSJr10/0pn+Fjo9ZUiXQMXv6uxHap1YWWKM6G8ZQMrU8EUggI4KNppc3xqzb+Av0Xc
         h5cDYihRaOvnhpQg3vljKWi8oqoGqYVDOBA5qPiXKoBw+D9u8fGPnVhrc9FeC7peD+qm
         Hfw7sPFpFhrV0xsm5xZJcHKzXg2BvO2Lq4Y25bK5nGgEOGE1u4ErENLb9AhOQI3Q8vTO
         EBNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        fh=+47Ug+/flgJWWBRPkZSwZDw+zypyH3k245OXKpoMMMg=;
        b=owXZAAgVLLAGxotaHzaKQ9q8wj0qP3rcT8F9amfaBn7IwiS20iAh0bgYAGukDV+ZoJ
         CqBlQBTYE/2XYlh/1n/lSJ4iiT2/tN1AKlJdWDvui6BurnACEGOqvFctNFlE4Bkh6pbo
         5secdhDf4o9X+F+vBRoITlLMR1iucGMTXfXFe+ZZO4OZMLY1TuAxWSfomyEu94GcAIUT
         g+ln1G8pzE9AmfHxdhQl4SvHF0GGuyxH2yEMghcIWA6xJV7rDDNe1xb6eUXD1MMuFXnd
         CGx+C3FOoxe3LmdPRQK6/B0s5SgrbvwLq9kvm3lFB8g9aE3l6cTQRY9/CEW75Mvj55Ah
         ZeJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754698; x=1797359498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=hMhnRgW+cVT3SOMgOTZp73cy+dNeRkFKHluxwA608euM6gfkM8GDYbDV4o9XDeQAyc
         lI76xclnaWJdbDN+9dwIbRffW6o/bVqJCJ1x+7220sTZX4Z3b8u27QNPK3yDuRToeEio
         NesAn8U14n/qpLygxszHJWEDgxaZbZectaCz5qpgpUHEf2ZR+Cwj+TSEboQAmskc1+xt
         l87J5fDmINgsKLP+QrCZOGWbrX+D2Qn+PSpr5FUkRMCtWBGN285LIA91IG0cAWbQhjE6
         ecUyyc8dZPHrFTiJ9uwrz1L3AzDGnH9v3hbuZ2lKaVboChEqWCOna5unPxUCf4mdEFjW
         cVMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754698; x=1797359498;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=XXsWztugiw6KJxrbl5NorM0NT75zSP2Xu82xL7NVyS3pqXAH4Nv7J25wBhD6kzu93l
         /R+icT1/EuJaEUJcWnrCDccJG6phSfQnIiaqxBskuWwnqDT4vBDxEsym8c1d+tizR2QZ
         Wm0/7X36koAiKc91z5skYBFcZWFdrzGel1O3ymLK5RM60AmRi2CU15jssImyahDb61/F
         zM9IwUl8hiHiz+UmO4uZrD3F6dPSJ93fv5f2pMz62O8k55+PgqBC866Yl+poHpoaZD5i
         UO20nCnXY1CmPKglz5zpQRlRfgn8r1FJ7rr7kT+2RFp0f1OBtun19DBJJHC4FIfzKn7s
         Kgag==
X-Forwarded-Encrypted: i=1; AL+hErGWAskHeQUKVZslWDDSGqawPcnTsxGQoJPCWYOBZBUwcc1ne3bS8+PjJWHts6zDj0Y09umGM4uCcQTIC0awO9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIGd1imARA5JXo+FnSzhAzGLEouK4qqWBQ4m9whkQWR7GUFh4b
	r1mu757A/L4VecBVoJgOZf1gq5dmlJ/ksD9fI62GCrqySi1G/I4rm2YRQPfBr4VLptVH1o1YE6+
	6hHR0HDwcKxcQ0g90dUCzuTLwFlkIc/g=
X-Gm-Gg: AZFdTZfycadRhU3K6t/dacgoIuBlxatszKBR6fXDIe/vu8O8cDNhfk0w/hAGsdYBN2i
	ocTAUxArAx0g/SZVesJ3WVBRG3GmqHb9YmprbZVtL5MIpvnj5YXtMqx9oH4cR54U7Hv6/MSjTdT
	l+lD9aNTDAawjByWx5HS9d47iiy2epWm+iQqar6z5WrMNn2L9NNAZL08EY7zdJznmPH8/586Xf6
	2u+kQqb/SStu738/0ZCWRRyyrahfdh6DemytV761cF8XabBWV/G4oLVq4vGPfh0kSjqkAVneNUN
	xW2XxXyRVL21DR6RIvaeFxC1/7BF9ErHJ1fgmXCtkazLb/KBZFaoDwcIggNGwHs3u8ghCQZzE6F
	7bxAO6Eu5cpHi99M9ulUGuNpj8FTarI59LVXMgrjx0jlT0If7WXBz4j1WwsiZ5vzdUhIJdQA2gS
	h/79fa1k5+17QXcGovS6iJRygbVkP+mpeCWWqMk/TYo/8bQYY9oM4kmb2iTwHjS9eIaDBYZW7LO
	bkH01aNgDib10oo2vBolanvX0/Yuco=
X-Received: by 2002:a05:6102:6cf:b0:7d8:7198:9ff with SMTP id
 ada2fe7eead31-7db48ac8f3cmr61428137.5.1796754697899; Tue, 08 Dec 2026
 10:31:37 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh> <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
In-Reply-To: <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 11:31:26 -0700
X-Gm-Features: Aa3M54pwP_ChFYes77yYFEyJHk8oNUU3pSOo_jtcQSuOnecEE-Cx7FAOnOjtRnQ
Message-ID: <CADvTj4o=rWqqEg4Kn8muLfXRkX4ECsNqRgRczunuG0NvhAUF6g@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Jens Axboe <axboe@kernel.dk>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Daan De Meyer <daan@amutable.com>, 
	Christian Brauner <brauner@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, 
	linux-bluetooth@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-ppp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-serial@vger.kernel.org, oe-linux-nfc@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:29=E2=80=AFAM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/7/26 11:12 PM, Greg Kroah-Hartman wrote:
> > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> >> Hi,
> >>
> >> ttys have no way of being told that a single read or write shouldn't
> >> block. IOCB_NOWAIT is never looked at, and the files don't set
> >> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> >> io-wq or issues it inline once poll says the tty is ready, where it ca=
n
> >> then sleep in io_uring_enter().
> >>
> >> Patches 1-2 are prep. The line discipline read and write ops get the
> >> kiocb rather than the file, and the read op becomes an iov_iter based
> >> one, which gets rid of the 64 byte bounce loop and the cookie
> >> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> >> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> >> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> >> failing a nowait write with -EINTR because io_uring task work is
> >> pending, and patch 6 adds a selftest for the io_uring case.
> >>
> >> One behavior change to note from patch 2: with VMIN above 64, a
> >> non-canonical read no longer returns after the first 64 bytes.
> >
> > So the goal here is to use io_uring for tty connections?  While that is
> > cool, who actually needs this?  Are people doing lots of tty connection=
s
> > that they care about the overhead of a normal read/write?
> >
> > Ok, as I write this, I guess cell modems would care as that's how cpus
> > are tied to them for network data, but even then, the overall speeds
> > seem quite low to require io_uring.
>
> The goal is not specifically to use io_uring for tty connections, it's
> to ensure that the kernel drivers are sane and predictable and allow the
> use of proper nonblocking IO for any device type, really. We have a long
> history of shitty and unreliable nonblock semantics, and let's not get
> into the historical mistake that is O_NONBLOCK!
>
> And while tty and model speeds are obviously low, there's no need to
> equate io_uring usage with only being for the fastest and lowest of
> lateancies. While it does do that, it's also just a generic async
> interface that you should be able to use across any file type,
> predictably.

One rather common issue I've run into is that uart TX doesn't have
a good way to provide frame separation, we can kind of hack around
this issue in userspace but it's not ideal so I had prototyped using
io_uring to allow submission of multiple opaque frames:
https://lore.kernel.org/all/20261208-submit-serial-framed-tx-v1-v1-0-07c775=
4dbdee@gmail.com/T/

>
> I sent out 11 short series for this, with the hopes of closing all of
> these gaps once and for all.
>
> > Anyway, sashiko turned up a few issues, if you want to address them?
>
> For sure, I'll take a look at them.
>
> --
> Jens Axboe
>
