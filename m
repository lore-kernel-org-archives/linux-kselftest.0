Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796671871;
	b=yLTdBI4xfG8tWLE7UdwW+L8NlUva8X0ZUs7XDjk9K8WmvFnRewflyWucVTJZwYA64ugi
	 ERvHZNZzCUK25n6lVXTzhEpzGb+GZPmTEdEgNZv31PeSYgdizsX12v4KF+90NUsgcYL81
	 7vaVKCsT6uPLDj9dNzQz/4rrhf3wdXzY0yZ/lT98mDR8mLITLkSNvAGUNrsIinj9lwQy9
	 PRzIb0pcGGjFTA0RiIYbWd7N5IEdbKh9vR8HZrbtn1NFGwT6MkMqeL6WTRdNn+XKNwbPn
	 GG50+KyuOoj8V1K9SKt6ds3fAyPBYFKo5CrZcCYz87ODrC270hMBIcVbDyLzBDC1zQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
	b=rHzOw9QBHoJ0viRqHMgDl52iVaykuXgCWFO6H9V7fQC6W/T/yI26WkR68Wv/xAb4y0Oq
	 WsPCo7KFB/gfUiZCx9qwoX2fWrHo8lf79OPiQugPoHbUJmctUkDcEweGpdT8DlVCkkkmh
	 gvvY3wI2kHhexHyuVVBeQY7L72nu8ZSC0APIHI+nYjU6xXhhaW8GSlwiUqCnvRHMxbQ6I
	 L25FG19r+EYSFzEb0nds3G85jNfn0y/wKn0JTTwqVqNRCt+PFzKTm4iGyOaIlavMcpmz0
	 X9XU1TKfBhpTHDfnu7gYRJ8Lv3RadNgNphqOP5izQBhWZrW8DWDT4bv4luW8RecbaIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW;
	arc=fail smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAA3606A330
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 19:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAAA3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55be673e029so42051cf.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 11:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671870; cv=none;
        d=google.com; s=arc-20260327;
        b=C+GJQhZsRJBS1Ei2D3f0tDSzSyJvoll/0GAfY1zIuxn3w59vDt50eKCHIqPsrneYcK
         NVck4PkOtLmkoddgfdc0+BoeXea5x3EqHrCKrIvKpzarvCKHcCeT+OPVg8IF3ero9w4l
         y3CJCwWjX1Ruuciwku3uEL16gruk9/5+lSJA6EAMa5Dou/RTxZJEXieT+9rC/XdifweA
         wOPd8pFr36gTSB6MoxXaQfAlq0v0jKMXKm0n1hppLHRQWGNaZj6DPPkdv5+UMuT0qA9Q
         HKSwRSlEJRzvtZTASecC+KcEn+efFA8nXZo8b1AvHCzSAoTjJGzhhpe6RwaEeDxK/9l9
         deVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        fh=VevsGizPLp0elKIiBbmc3dYGGepB6IBOYWtx7w/KqQw=;
        b=pFa4vdkrw1fjIZyXOMgkEJnV3cVsELZ+7J57Csu2upSK6tYTnn6ZNGEN4FR0c70D21
         sS702yha+qWbbYlRZt9f2QSYqJPwV0+DIRb6JfT5g1+//MnGSvxH0XvRuUV6kSW2cxi7
         B4gL80FwAlRhJDc3Pn8nxrKJc0gC5Z694KQUOqgLbdUakCu/LE5+jNudDAI+aGMJpyxE
         2XVgtOwOUkaePV+KeOevZmmvHFygDvDavOPXwpRF6Tx8+4CCiqZZqPwHnd5+UNvg28fa
         1g6ZDD0PUb7L7BIIBfwsa8VO7Ax6zxqTEmoHVl7KMA9gLWx97EUUTGVwJxXg9GhK5vhO
         FTmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671870; x=1797276670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=ONomxHEWgBbbP96n5WIbrwDVEY2pRmkoiupVrqvyALuQKL+AHTsuu/7HVJZK6Zvf1D
         ZBCCl2Mns/2ES9MYm0rCyXet+SeaIYLdq+Zdn/jlTK0bL2NYig2G5Lvobyj/9hG7uQcC
         XXL3/GrLYOF/45EJXzLYHOnugxKzNb7bPSENtBkTEHQt86xamBptRSB6ACRQ3Y2lDrDj
         HKRgVdAH9zYE8xWzjMf/FesJoJW4eiaLAzqm5gwHhKbxM56y3j5ZK5W9kAwxouBh8se2
         x4Z+DbmeKe4uTqkYLaJMO6BxiidtSw3MeVlrKWuW+JnoWG8nFfXU4TQom+ZHa+x9pzd6
         09yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671870; x=1797276670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=PB42+ecpH0dD0bU5xnzIxdx86EwH+5oInZAPtf8P5N0PQTpljNWRY43WprLe8Fe5cQ
         3LY+p0y+DV5vhs1xC0KDJg9sqxFWYmzggGzMN6ENK6ZXPMDLYIhdOnjZV4XbKCIa2/au
         AJL6+GwR196QONmgaIVT0ktWIdHsN0PdQb0tMztYImzk1hUM5mMzGvZx75RnKE+8LZfY
         OWix3FP8mqzQQ+dto2Rc8jDFtIYmv77KA4FAcv2f3k6ZuaaFbR1xrjK3DhcdcfRyeRJs
         G21OUIHgmDivt6dO6gVhPrZhjZ+dMUve5Ha9xYVtEBrBw/WTIazN632/TCepyDWMkMod
         5Ziw==
X-Forwarded-Encrypted: i=1; AL+hErF60qxLORl3sYTqBdsRLUbfaLL76G9Qpm0oD5H5Oh7TNua9wbV9WxpqaHhD8WDMuxMKKASHrtwd1wv5xw3JXEU=@vger.kernel.org
X-Gm-Message-State: APuU4Z89+fq8z2xZrNpve+JiLS9UYRMG2c4xBvvQ4TNeZNr5tyJXZUiH
	saDGZPDOLv7E1CJgdiwUTeAi/d27rOkP1jSvaJSPHlfQHuf37WludBXMoF7UXpRsQjDqzlFVgoC
	K2WrOn3qehGlTkoF/HYi7M40oqxkMYwfirk28bJVl
X-Gm-Gg: AZFdTZdgDi/9e9S53oWWaFmoZ6knvNc+rwI+bsuyhTNXigHPdXyWje3WXKLufnWAqWJ
	DHlyPiG7qkGwcX02Kec7Lb98nxHGzviTE/9vMMPS2pOVy3Mr2dd1f/WtoG0sX587xzIXiovlXat
	Q9DCuKPDWviZr9/rWtEQVEaWKOVqgUIguZgYkuvhxnLl7cu1n1R4xNjvaNv1WN027/1ydrb9QH/
	cHmkOVgYxP2E2eKB2atluddd6MP7huLmUxY8KC2lh+SMF+7jFEnY9mlhr/W1avhveh8dY8yu3Jk
	q69e7sKsOSWLTUrZtrcVsqpTKgmPj0lCmVS92sldB/Sa3mwN6tU6W97b/1Ie/pUJBdKJ+j13Iys
	0HzRML47YOn0p0B5H178WmDgEwjob/lxdeht3p0BampFKn3mrHq9L/Lxa3kWgkydyMI4=
X-Received: by 2002:a05:622a:228a:b0:55e:36e8:b804 with SMTP id
 d75a77b69052e-55e684967e3mr972951cf.21.1796671869369; Mon, 07 Dec 2026
 11:31:09 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-13-irogers@google.com>
 <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
In-Reply-To: <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:30:56 -0800
X-Gm-Features: Aa3M54oiid4ObWsFgWQoeJVMnFdShuU3NwdSZHiJrJXvzTFxbw2Re707CP1dkAo
Message-ID: <CAP-5=fX7JTcMOo2pxVzdzQvj9SDoRdmnCkn1=8QO4GLCGL0R-w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:43 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > +   if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED)
> > +           goto the_end;
> > +
> > +   if (row.ra_rule != DWARF_CFI_RULE_OFFSET)
> > +           goto err;
>
> Good: For RA rule only OFFSET is supported.  SP and FP rules may need
> checking (see below).
> ...
> > +   if (row.fp_rule == DWARF_CFI_RULE_OFFSET) {
> > +           if (!deref_stack_reg(state, cfa + row.fp_off, &state->bp))
> > +                   goto err;
> > +   } else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET) {
> > +           if (!deref_stack_reg(state, state->bp + row.fp_off, &state->bp))
> > +                   goto err;
> > +   }
>
> IIUC any other FP rule falls through and is implicitly handled as SAME.
> Furthermore row.sp_rule is not checked anywhere, so that any SP rule is
> explicitly handled as SP = CFA.  The implementations for the other archs
> are similar.  Maybe I am missing something.

Good catch -- you're right, implicitly falling through on unhandled
sp_rule / fp_rule values (especially once VAL_OFFSET and REGISTER are
supported) would silently mis-unwind instead of returning an error.

Following Peter's feedback on x86-64 kernel CFI unwinding, the kernel
unwinder patches are deferred from RFC v3 (keeping v3 focused on
user-space unwind_user). In the user-space unwinder
(kernel/unwind/user.c and user_cfi.c), all CFA, SP, FP, and RA rules are
now handled via explicit switch statements with default error returns
and a clear comment for DWARF_CFI_RULE_UNDEFINED terminating the walk.

Thanks,
Ian
