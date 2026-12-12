Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797065308;
	b=TkGcZ7y6pATxt14k+Rl9gCzLWWgHZh2MNDMSi+I2fKjXzYtW0jnfxo69wPna4zOK0gjo
	 Kf/y5KX5MnnxH7Akw4kkfkVBhmXA5uQx/f2MLv9SP/6TKUNqVwJr7rm0ZiH/tDE5rNwCc
	 Han/baxzvd148LV5YCU/uA6Ux+TZrRbAoGKEyFtzqJLH4UVSM7TPWFXpBQpX/cW6C+piA
	 obm3v5abwEyzVW7Jg76Y9uGqVb3XLacurviR7//SzJ925p8ApB37F4Ig6jQogSgqn586q
	 SouTYorSZ4NkINlLfYbqT8FkHbPfkPjlhhge8i99cSbDPtJkiF6hYBQ/clzxp+l6Zuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065308;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
	b=zvP4v08upp/m9Gw3ABVujYw3LBD+cKCMItMcltSybPYYUpMoRt+TCWVrSlb46sy/Rbdj
	 svjlces1rVLWrLTVAGgGbl9JMnHcmCDfpjfMkxTYBCKoxDvPM7f37OZCF0lufaz1xFNrH
	 4T8Y5ZR00udmGvjljl2qeeZb73qWkBZG0R/UcDXht36VHsZzrY0Q9FIzfEglYKwYi3pmm
	 MAIS5jumVUZDHstl9DVGGfibDOLp/IbAnTjff5N6oF2GB1dWvUUmggJxJsqRI/cd5USJ8
	 k+X2Kd2lk2L+j+s4PhwMmFCwAeJZF0aEUhxb9hxEdRv9pWY3l/qJBWA3fK7fGkANPqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dt4rLosJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TaQTUg7+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7466606A327
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 08:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7466606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dt4rLosJ;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TaQTUg7+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797065306;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
	b=Dt4rLosJMfDAYk9qrwo95NFfBrF4fjQYPhQTY99YDc6i1sb7MwfqGsKQLa/mpetoST4Jzz
	cJcjcCmN28JB0D2jbF/mGrBqb5/gmJIbc/rKV88WHR7W/hC3cD+EaGx7uZuk/yQATvi1us
	Owq1VbZvDkE9wylzJOXKq8LfmIp8V9w=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-101-Y0A2JUIiOM6UEBbBzEKWTw-1; Sat, 12 Dec 2026 08:48:24 +0000
X-MC-Unique: Y0A2JUIiOM6UEBbBzEKWTw-1
X-Mimecast-MFC-AGG-ID: Y0A2JUIiOM6UEBbBzEKWTw_1797065304
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1abe80f8bso11371a12.3
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 00:48:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797065304; cv=none;
        d=google.com; s=arc-20260327;
        b=kr/7LW5Uidr0sKJncOw0QF8+NyAhZMQmuBOHUHIlkvVSx5Px1M/pxWSHs4lmsjMndD
         NMtu2gqb9xYQ0Zpn5LqSInK2uiWG+W4IWEp8/6OlEXtnefdpCmh/DE677c4h2/4Eivxr
         92SW0Jsq0F+01xvwIFXPHDmdBBDkgLFaRyagw5W7Ba9GBtPU6L6aE/Kcl7SfuGof7yeF
         7bEr7Ne95zc7vu7b+7NRySCvsSaJlQ3tdniS9o/x7KVmMsbw7QSpLRLz84J9KlRzJJcN
         ex576xdXl19MKC0BNjvAG09ka8cgRgWhjQ52xw5daDSNiZDnARykN65Wet04Hkj0ywMF
         TJRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
        fh=VKNNjOO1uU6+4YNPaBoAAHEG09VQVWjfhCaxhU9wk3M=;
        b=PMk5ZNuqNr5iqKSGTf893rKBV65hSZBbYaojLBc+97k/MJvG04pF+MgHLzn9D51ndl
         FVJ200B5GfyFsBflb3WgbYATMKAl1uXGRQWP1a+Hz8n13BasRl2DDBOXAZ5P3h67RUXi
         bzD+ZKOx+GelsMcut12gO0hFqgDsWYUvagsJ37BDMHYXWxAUjugPbb1GS58jXEpHNp8k
         wEgbzN/9G7tZmK+hRsLgGypZhG5Ak/nRR/tQsHtPtx5xqMZVjPmQiQRAfO/8BmEKmkXj
         9U8bdIPfWTaVUjXjwC+vZ5NkiZCiNlLHvUd9kgOxjsgf/o8lxTJjmyI5l0E4KAKwdso7
         z0EA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797065304; x=1797670104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
        b=TaQTUg7+JCj+MJ0obiq/UpfRgZqx5Tduy9mUNLuiMwkm1wPGrrWwGAXq8bla41Cv+b
         isnWlEp+oIIsMfSk0Mg78CSljXF3MvEPVAwXj1pi+Drj/sTNKxd2mRqsA+h96YvP7O9b
         Jz+7CeJLLyRTfU8M6f7cPgt3YgBkWfELXPNjd5t9L+w1qkgK4kyYfonhq9ay2Pm3SuMM
         9rD5yzS4Gylt6OYP5bIttLwnZ5qtqzV8gSlgrNfn1N5leaEGtURmpj3Z2HH3c01TiP3J
         IjhzV1sX5tsmdtrRuUjxNZqvqQkGQlFT+KMFm7+Z5fWJ2qZj8WtC4aGfXYawfDGG38Ft
         4TBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065304; x=1797670104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
        b=1nH+jg4zWx2yU6J+cu8XTtUTxjgb+pmuX4kJmzdg+rvkuR4x+SfIj4CLOb6ofku1Z1
         AffK/ZSL2sy38L/MirYO+nLwY7nX0b6ldArHpK+flKps1nOxoB3qkBSj35irVWtiT6gu
         EVc+zgjTehGwnYXwQ987Csb61xhjZzg0mxJli/lrXK03sJ9WVPB2IRb8nF9aCW6mBljG
         iOkfSMRxRNJxPClBU6NvJwbTcKczxb+qWerbpE9h+aGOvtntXvPrI7ul1fePfyAhyFPb
         1r2Gu4Bof+8aF0rNtj5yWSLOzSG5sVXQ+weZ4wXpUhwTlVHaEo1Li2MTWpmic9pkDLLx
         +AeQ==
X-Forwarded-Encrypted: i=1; AL+hErHZBDxaWLohhOHUMXE1z5ws0dmUMjOlU25Q4XC9Epo+GKDELAuDfdV1wjkNiqhXvuEdanMCMwguEFa6eFsi+r4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DL8O4EtVa2NYpWVuBMLiDGkn1N+cKtwObTRbpgzz5nMwqwXDK
	Hc6ZO+b0uXLvzJLFewvrnxJFBiL1Yz0WDFLqfYOdJ+FnSurt0NmyUfF4CD0ee7wi1ejvLk72/zr
	uKBGlUor+X669wHwmywRiGYPRRILwWHhb9LNl4DgI1+9Vbg/5hDAsuS3FpL2vhKISJs90TMJhGs
	q5T7GM+im32EPFF9Ef4wSM9BROuYLPTROCbGuYo3dNw7cY
X-Gm-Gg: AZFdTZe3h0mBNUb5uRRuHMoVtIoQNqyTKBXqh9x8n625J1CkUz8y0fwO/lzD+PIdLtd
	AWtd982HTNd7tgdCNaZoLB92I5NE06B6wt8h5LQbIrx5ABhQQqXn7OantLwrtVDU3YYuM9SbqM8
	YOSQXu+IIGxsbhiLUZ8ko0ySx8W0HvM3q6mM/hRW4sgFPeYfmo/nf2MhVnWsbstDw6Y7s3XcjEY
	F6oxk7Pwyc+Y3qSb5kl9swySaOh+CzUPSAoF6/cGHcH5pF/QILuPyzGdxKeMeTrA8T/afTgBHtq
	yaGOmtVYq+2ixq+3BiLR
X-Received: by 2002:a05:6a21:9190:b0:41c:74f1:1462 with SMTP id adf61e73a8af0-422f4568144mr882894637.46.1797065303757;
        Sat, 12 Dec 2026 00:48:23 -0800 (PST)
X-Received: by 2002:a05:6a21:9190:b0:41c:74f1:1462 with SMTP id
 adf61e73a8af0-422f4568144mr882876637.46.1797065303328; Sat, 12 Dec 2026
 00:48:23 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261211233048.1287415-1-pbonzini@redhat.com>
 <6f4253da34393cc185c3a56eccb11580b8351b8c.camel@infradead.org>
In-Reply-To: <6f4253da34393cc185c3a56eccb11580b8351b8c.camel@infradead.org>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Sat, 12 Dec 2026 09:48:10 +0100
X-Gm-Features: Aa3M54rbXNu6wLwbYSWXSyZWEQTQ2qfJH5lZnNH4FrMUYvu3mqKIrAHUc79IQ-I
Message-ID: <CABgObfb=cFqWzf4=k7SNJJ0tg_b9S-UZdYPUNm+kS0V55_ua4Q@mail.gmail.com>
Subject: Re: [PATCH v13 00/26] KVM: x86: Cleaning up the KVM clock mess, part 2
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	xen-devel@lists.xenproject.org, x86@kernel.org, 
	Sean Christopherson <seanjc@google.com>, Paul Durrant <paul@xen.org>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Juergen Gross <jgross@suse.com>, Boris Ostrovsky <boris.ostrovsky@oracle.com>, 
	Jonathan Cameron <jic23@kernel.org>, Sascha Bischoff <Sascha.Bischoff@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Joey Gouly <joey.gouly@arm.com>, Jack Allister <jalliste@amazon.com>, 
	Dongli Zhang <dongli.zhang@oracle.com>, joe.jin@oracle.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 2:11=E2=80=AFAM David Woodhouse <dwmw2@infradead.or=
g> wrote:
> > Tell a friend of your friend (translation: a model from a different ven=
dor)
> > to go through them with a fine-toothed comb, and make sure that they ar=
e useful
> > and grammatical.  And if it really wants em dashes they must be old sch=
ool
> > TeX "---", not Unicode crap that doesn't even look like an em dash.
>
> I think those were mostly me. I've been typing proper emdashes with my
> own meat fingers since the 1990s, and most of this series is from
> before we had friends to do the typing for us. Whether it looks like an
> emdash when your software renders it is your business; it certainly
> *is* one.

 I am absolutely not against Unicode in general, but '=E2=80=94' in monospa=
ce
font looks more like an en-dash, which is why it is often styled with
spaces on the side for material destined to terminals. That looks
weird=E2=80=94the convention is to leave no spaces on the side).

Oh wait. I just learnt that in the UK it's common to use spaced *en*
dashes, sometimes with a thinner space on the side. The origin lies in
narrow newspaper columns but it is used everywhere. Maybe that is it,
as the dash would look right to you in monospace font as well.

Either way, I'll be more constructive and reply to individual patches.

Paolo

On Sat, Dec 12, 2026 at 2:11=E2=80=AFAM David Woodhouse <dwmw2@infradead.or=
g> wrote:
>
> On Sat, 2026-12-12 at 00:30 +0100, Paolo Bonzini wrote:
> > On Wed, 11 Nov 2026 10:08:56 -0800, David Woodhouse wrote:
> > > From: David Woodhouse <dwmw@amazon.co.uk>
> > >
> > > This is the second half of the KVM clock series which has been churni=
ng
> > > since about 2024. The first half=C2=B9 is upstream as of 7.4-rc1 (yay=
!).  This is
> > > the remainder =E2=80=94 the masterclock overhaul, and new API for fix=
ing migration.
> > >
> > > Sashiko is helping by finding lots of things which have been fairly h=
osed
> > > in kvmclock since its inception, as well as things I've managed to sc=
rew
> > > up for myself along the way.
> > >
> > > As of v12, a guest can no longer force the KVM clock out of masterclo=
ck
> > > mode at all. Even the old SYSTEM_TIME MSR (and that SUSE kernel from =
2006)
> > > is satisfied by updating the master clock when the MSR is rewritten.
> > >
> > > Tree: https://git.infradead.org/users/dwmw2/linux.git/shortlog/refs/h=
eads/kvmclock13
> > >
> > > v13 follows one more on-list sashiko round, a second 0day report=E2=
=81=B4, and
> > > eleven rounds of review-and-fixup with sashiko locally. Two
> > > pre-existing bugs the review flushed out are split out as standalone
> > > fixes with Fixes: tags (new patches 7 and 9), so the series is now 26
> > > patches. In detail:
> >
> > I would say Reviewed-by, but honestly the amount of asinine comments in
> > the code is preventing me from doing that.
> >
> > Tell a friend of your friend (translation: a model from a different ven=
dor)
> > to go through them with a fine-toothed comb, and make sure that they ar=
e useful
> > and grammatical.  And if it really wants em dashes they must be old sch=
ool
> > TeX "---", not Unicode crap that doesn't even look like an em dash.
>
> I think those were mostly me. I've been typing proper emdashes with my
> own meat fingers since the 1990s, and most of this series is from
> before we had friends to do the typing for us. Whether it looks like an
> emdash when your software renders it is your business; it certainly
> *is* one.
>
> As for '---', we don't use trigraphs in C any more, and I don't see why
> we should use '---' or '(C)' either when we have perfectly serviceable
> '=C2=A9' and '=E2=80=94' right there easily accessible on the keyboard =
=E2=98=BA.
>
> But sure, I'll do another pass. You'll pry my emdashes out of my cold
> dead (meat) fingers though.
>
> > This is what I have:
>
> I pointed it at years of my commit comments and mailing list messages,
> and a handful of other documents I've written, and told it to build a
> 'dwmw2-voice' skill. It kind of helps, and I'll see if your additions
> make it do a better job. But again, I don't really think it wrote most
> of these. I've been writing like AI since before AI existed :)
