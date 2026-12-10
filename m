Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867222;
	b=CjcQw6XuY4NUCOSRH6XUOoOfqVWJujj8l3AdGrMh4pIHZtzoAAuOM4T4PiGOyHwPH4ca
	 cROGjlW3rO/KfN0QDrUQVLh9qfzAxCKbtmSlFUa2SYLwMoPwQP0iXii9Go32oR6uwdXAi
	 MVeyflUn/sCpLHxjPnXDLNjNhFcyMU61HYa2zoDJK3GMtYG76Yss4kOkkKjnzftGyVQlA
	 n0XkiLXtnAaBhhNnANFTt+tWecwPP3ZJVXc1cmP4FbUEkEfvCYckhdSgy2phRID3qVpwx
	 VbC+RsTz206c99ow4WbtHjQwDHGLfTIwW/B/vyGiIRn6XgcIbzc5n0WrDySb8eiktlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
	b=aru+DvKO3j5AgADd4xn3t6KtY+QvZ17JoNpyDPc9EwioZK02nUTtC6s7Tf2glmOqRdtX
	 E+UauxlabnyxA7IWzAPY3kSZlUpFTnm3+V726JPOy0tqK6vycJDGBHa4NanRkTTUqAmri
	 rvehaco1QxCcinmT5Z2hKTzXRkB96VhWSo43f65fEicG+HIcYMorMITbrhL642XedBd8j
	 3ReE4QS/6kt+4mxs6QPbAv02a1EZtVm1i3G4YjdNTmNN2lH3Ud9+eGFnLm1CRzkG0HSD3
	 r4x2faJeSefkV0x3B3XEYi/t+b/lY4WUYUqj1AZRzJwbvSkbW/9Jj5vz35iiCSDKawQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="Av9/q82K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4498B606A323
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 01:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4498B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Av9/q82K
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so66183a12.2
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 17:47:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867221; cv=none;
        d=google.com; s=arc-20260327;
        b=TXcOwg1ONWbsvSbPDTWxeU6gv2tDKaTmDwpLtKk1/VejKcUUGF+ag1h2tH/iskNo70
         mL3s3wIVJ3ZEgu4slNmO+7jD8ILYpIv5gvq2ZdZriyHJjNxj9CvF+SZLQFu+l9Vb9I6L
         S6NxNzINa5sl+05db6xVp41+LeuOBjv+7WWlehZ2qfVZdmj3N1KmNzz7Zqvuh/mr53s0
         MybrrzJ44RS/H70pS1pzN29mRXKSjWxGBIynewq6geh+FVVMNnRsIRHs2xJZaZkNUFgk
         229nD8WlBPOo1iQssBO2ZMF4XCUKbyLjRTFbGD3y66LVFenNV7LTsAbjL2WKLzVsVgGz
         p3Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
        fh=n70wdB/x700dBeiBfEfmOKrUNQN8Pp+Xs6m7KVvVpUI=;
        b=XTpMhOaLFv6buC44MKbedOAPOILynpXDpz/pweQw2C9j0ETRLgVvF10f9rObAO2+Jc
         sjO1tD9La0pBZj7ThCo+nv9gqt8iQM7PISPVq34xfNPK2RBTKCWaqy6W1tMOSfoGDVEP
         cEfbJrzngSunv+f9y3DTS2eJ5RZ11ah5/IKwY3EUQ/ncp0MzCpgHa7xUXMJg4K9GYvFi
         IE3utoaeyFUE3HECDuma/vq+Rw1eAmMifat6B25pIrZfzDjhL1NOpHtcyzqhIqEQdM1s
         CacoE5RdDfLmQFy0dQz0Rty0IBfgixG4thQttZw1VAAqk2YXEFyVjIKzISg0EADz5sSo
         SveQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796867221; x=1797472021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
        b=Av9/q82KaSpOiVMfR9CBKl9dWBSMyDxbco5irQ40VflrmAdsRI+CwWFe8pktp5vhoe
         odVn3bLPde03RIzOgVNW5zmMMECAN7bZXM5XWH97lfaZ1exkKi0n6/gCNbfkAnWuvLMc
         0+1sdntxPycBV5YW9T5iizV/0yNqBiJR1lN0guI8Q/Y7Muas2vUGQQBius7c2YUfhqoI
         L6CVrq1AQu6dr7BFrEawK1uCHpm95KPKAu5Uf1dXkEOBjZwzbZLmQPyr41bM2PDx/2fM
         JFTc+bQ6BYv4OwKIERdNrF2awhfC5Y/FjQsHp9if4tXxSxF4brPGhyfPzILVeLSWJ2XP
         huoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867221; x=1797472021;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
        b=BVdaZPIWi7WqFf0Ezsh8SX/qD0PinXh3aGRodHDnqsqouE6CiRKtrkU/0va7zqQVcb
         Z35LNBVjmh0XbIsJk581f+vgjx2Xd2VjV5k/h9so0+uahzZ3MHuv9SyGUKCpaYyy7A4x
         WUbDMuXgWPjOT7bZC7Cb728NmQveD0adQSg/zQqftg1uGx972gz2enHrbVbGhDtjw01k
         NMePK5dCbzGr/3lnVwwNQm1uHCjFjDmFrUno7ey7hSaLLnNAB9coqthhErfskVO7nwUi
         DPTR8PFS68/WGrNXuq9USwRP6pX668wYnBp3ijlELyppMRtTXYWYAQpleYOpeAgIgUy7
         iPzA==
X-Forwarded-Encrypted: i=1; AL+hErEOq5f2Hbn4QB67oZLW7pSen4BVtEBfRDJv3rf8TwOKZBfb3e+vLfNjjG7V6rWPMkeKihRB8J+nzbtFxj73Ty0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fcp3yIqzhMyaduFxyGBW1qLVMeZ5jaOgMsdu4sLlZDwoV/662
	CVMBy+WvzB7IhQctlxkHTT0+cH4bvKlyQgNywhIk0PRQlq4I18tJ+R4O/yGgWviImzHZWJopkXb
	Apo368cOUFWmeXgo/RvT6CE9RoexkJYwQ9wkFXETaXKuiCahCZWaiVw==
X-Gm-Gg: AZFdTZcLvXq7C3fQ461fo/5hkbkAwYIyKR8WenRQfHvWe0CEC4Hzu+Drwxnl9ux4N1H
	aB/hACRrAYCHqam/EbE9UZ6mpDuUUgPJx7hOrWEbH74a5lD5b4baFeh1uOy0PtfmYxwFre6fNhr
	T1N34ArJy+m3bBb4W3mwaTveooiq/FPbwJvb7acs3inL7zworajm+/HqHQnDCkdBuGlhCNEmsXu
	TA6cJdyVrDD75D4RfmG7NEUxGwJuOSEQaGCh6IMM4A2w6/vzwXEjHRsHCyxzeDbSqQof1MRsnZ4
	gcxmGjBHLgiqEY09OR3rB8J0aIWS5iUhO8EfWTBzigfoz9dC1r4zFsBLdnBozOCb6ES+662uRnq
	dI2LSZGAyrr9RyujMHVYdXM6YEpFZdr1XBzyWvd5u6MikrGmr9TCzI5WDmSzidhkKFSmD
X-Received: by 2002:a05:6a21:468a:b0:3eb:3b69:77b1 with SMTP id
 adf61e73a8af0-41c5bdd1f68mr4760777637.46.1796867221338; Wed, 09 Dec 2026
 17:47:01 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
 <20261207114433.2340643-5-caixinchen1@huawei.com> <CAHC9VhQR3gkf5H7hc2uG+nGHCvJVoDg1vQyv6G2SDx1_usAVdg@mail.gmail.com>
 <e00e996a-1372-44ec-849f-990f24a71727@huawei.com>
In-Reply-To: <e00e996a-1372-44ec-849f-990f24a71727@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 20:46:49 -0500
X-Gm-Features: Aa3M54pimV-qnuzWW_jEPxJstX60aF5SK3PDvs2mpid57rKZCgYGvgicGfp1-BY
Message-ID: <CAHC9VhSa+eK1GVRsm=AdJd_UbJyWgmakSo-wOONyGJJ8BEgHXQ@mail.gmail.com>
Subject: Re: [PATCH v5 4/8] lsm: remove unused lockdown audit data
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
	jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, kalevi@kolttonen.fi, 
	maguicai@kylinos.cn, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, lujialin4@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:34=E2=80=AFPM Cai Xinchen <caixinchen1@huawei.com>=
 wrote:
>
> Take this via the LSM tree, thanks you.

Merged into lsm/dev, thanks!

> On 12/10/2026 4:19 AM, Paul Moore wrote:
> > On Mon, Dec 7, 2026 at 6:13=E2=80=AFAM Cai Xinchen <caixinchen1@huawei.=
com> wrote:
> >> Commit f5d0e5e9d72d ("selinux: remove the SELinux lockdown
> >> implementation") removed the only producer of LSM_AUDIT_DATA_LOCKDOWN.
> >> The type, the u.reason union member and the audit formatting case are =
now
> >> dead, so drop them.
> >>
> >> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> >> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> >> ---
> >>   include/linux/lsm_audit.h | 2 --
> >>   security/lsm_audit.c      | 4 ----
> >>   2 files changed, 6 deletions(-)
> > This looks fine to me, and we can probably merge this regardless of
> > the other patches in the patchset, would you like me to take this via
> > the LSM tree now, or would you prefer to take it via the Lockdown
> > tree?
> >
> > Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
