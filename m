Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796866871;
	b=dfiuEV1BXonCh/nv1TE40CEVHJ8aua8+PLzvwebEKY7EczN4Pw8jDI+bQjBfooLt4QXv
	 cGMHRNIloNNP0mFl/rc17Jx9zGdLmXkUnKQvabTH8erlgK06JVWcreKRdAR1W9crDFDaU
	 9AGEt7ZGblFE2/9DrMXligUc0ui3vO+j79YIiPi6gdfrewsw6jwbKoecRJO0ukOOqp4mr
	 CaEwfJbFg9rHPeqPpK1oogK28gdLTvKDLzOjn/svJ6bdSw3DEHa+/9Py8Otluw9JTratw
	 1F/j5YN2e0y9aYD2kk4z0pjRU+Su4f6K91fmofnz9wg3fMJlsYOwjO1+0ctwi4kCkMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zC4EqbzJfJsEm2kj3CEigbT+GVD/bxnwGdB5aevKRpc=;
	b=x0/zb2d/6ZfJG7wGPyBHJFMVII0n9fZQT5jeK9P3Xneock9GTHuTOIsO+nO0iEkKO/Nu
	 L0TNFz38VwFuqceWkwZUuOQBvP53gF4UH2T8ZizPFX5jd9wKU+ct1DRu7i6Z5HQ1o7JM8
	 LIIy0KY5eI1tbAFN3DlkVHFLMEVoIFEAJkxxD9rVls35OJbo71i/BKEDbZm7qq1/y+zfN
	 hGSpO1S4pB+Yt239UyGIj/w30fwFcSHbJcLTQbhHr4JuRVM4uBDgv+DXCD+HQI1/7LDaH
	 KCeInaN1OXhDF9o+4mcHX6aHT2iJ9qesK3F4q5bXBrHn3oCjPJTgHoLqRAxTpUJRusA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=AgmD428t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF49606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 01:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=AgmD428t
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0426a65e0so9813215ad.3
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 17:41:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796866870; cv=none;
        d=google.com; s=arc-20260327;
        b=A5jTuhnM+iAxz0vOtgxzkqIudNMiJMFbD8cKmlUFKhhaHOK/LrdwyJeqiZYP5aRIH2
         nwdDL7/CHwZLU8tVXQMSq6cuW+pclWQwT8DckA1ALjIVFL5qnOpXzxPDFGhmC23cDQNU
         LSolsYZBC+93WRkGgC/l1DcgtwVZminyf6fVr/I4h8j3kOxAgdWAq1Wt8owuRg4Rd790
         XO7JzaL7zb0oft72kgeXaywFM5RBHXTE6Gpp97LZzOyi1W1vzJqoDcuWcflCprQCo6gu
         jXOLlWqkpAIsuCXqkWVm0W0CDJXt3ECThJyDsXOx+1fEU/dlCh9GwsAbg5odMijtz1W4
         ksPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zC4EqbzJfJsEm2kj3CEigbT+GVD/bxnwGdB5aevKRpc=;
        fh=ISghBqwLiv22DxVnmNvvX9U2OND1HK7qFHgJo/xSgZk=;
        b=V0vQzI7gBoC6dN03kLeK95c6EmcqYmkb+oOM86XEzE2PeqXrGTTExCIxiAcZspROZ4
         bhDayQyCHR1DnGRpzDu85vx55ZBRimVARri+DfcvheMovK0vTlCQmGLatD+PfrWr69S3
         eZ5p8pqYrORnw4RzHYjEkiHal68+C7/qga8sXS/SImWIlkld8Qr5LsA/KRzKJqKYHYb3
         uAiaDuckJ8I5WZmlxbGlYnwHznbWz5BgXvWCCWTJrIEkPrZvDZn1tnb6L5dr/1oyJSO5
         5kkBjuGASnLfK+LxmB/38zAHz9/EPu1XyawFPdQGsdscASWTAzR6ljH+4QjRRkgXEnnC
         iOkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796866870; x=1797471670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zC4EqbzJfJsEm2kj3CEigbT+GVD/bxnwGdB5aevKRpc=;
        b=AgmD428t67MaYKcwIhQxyuODsixal2YWmc9BLeK+c2uONjz+7mgj+zZy344pByC++U
         lV9nFl7M2yob34nAg6lJtXg+PhY/1b5W8OSrHEMdxfClqUw5GUTPoLIjWa9tbjJQP5Yn
         CF9xznGCY+QknUWDqrVPxZ0CcSPD1Vy2llQoh3+TixPooUFobpwpughxEL2mYgnTRk3N
         OVbaVr2WKM7t50EQQC5vPcwvr6fRfvSC8OLU48Jdw2EBjgyOBjjzfutokLnt7lPmHO4P
         cs4UdAtT7S4wfqifhFrCl+be3I7/2BYRZ83Z7oAw/+j1RifBeMuc0Ojt4iBYR23HCQaV
         /39Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866870; x=1797471670;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zC4EqbzJfJsEm2kj3CEigbT+GVD/bxnwGdB5aevKRpc=;
        b=QufwN+EKv1qRLmTSIYtwC9J9g8aYAA0FbNMEio0eeEVfzm5crm39jOkFMFbyw3pAt5
         U4tZKWgg866vHtl75dg8z5kAzh3NfM2R/WyJB/KumnKq0XBe+qLEJeeZnwsbDq9gF0vp
         h/7dCYDHQtsUETzhTGZZTFcv2Zi6XmAyQEE9O0AJVPEDC9s1viXirBikz1KDcqKugtZT
         g6acI/+Yl8VN9NabeLKZ3b+HzCXbzOEGDJ6sf20k/t7CON5KX/2Wvxu2ehqL1L+wtZ7F
         9rG8pBYUHAGX3fgokX24KJb5hxQIntpUTLUYhmb2HJEv1qqlhLRDX0y5rGZ8pKuM3lrj
         TgrQ==
X-Forwarded-Encrypted: i=1; AL+hErHc/4kXi+XqHs96s0pMXERFZoYEdC+spSvKFbT5t18wMXwaTzbEEFKHhi47g8U0gzQhqcH4BPIdIQ5GgKgY1BA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE6up7FDSysFrscOUfJTyu/ueeeeIMULILrUGTxdCcllEe2wL8
	WRzZ0iI6K3QOs/xLoz3hXO+K0H3HjCI6GYHz0PRIxNv4ufufSKHyanxW1u7Ebo1euZB9vHt0dNp
	6Fnoe4qqLwcCpqTdIPFTqNtsIm51hz5vlR0vgNF3C
X-Gm-Gg: AZFdTZe3t6/DWhUhCBwBKzSYPDLJcgKcpqnRuwfGVvVW3YNe8AfcVF5XuJlWpAJ9TEz
	elq8yNOLfGds7yPY625g8D4X/E/0GJDGiXxg3foQfNHr7NpjPhNZtgEhrLI7kBPojIcnofvITx/
	WhJdQTzhoOL+bSturiONg6SBr4F3+qiZgjXvnVSPnJXVFwrb0Pk/w3RJHlYrgJJSVqxwoCTVX58
	PlhYWN8Isgztzscn4SMsBrivCz1Ofa8LYRzBRYvZARh3oOuWgla7Ojpj4t9M8CrJYcrGLFg6GwU
	ic0GTXu4KroeIK57UHY4lr7+ejFCtVv7r7DOtbmvPQW12vj63YNPhTH56l053nYzg5nIQ1iYnIJ
	XjzMS9HOx/Q2KmmiAtaaaqeQVQ68ILfyQTQpKPGyg2PlYuNfpSMHwLaOSsb9Z69jfsEV1
X-Received: by 2002:a17:902:ea08:b0:2e9:95c0:7c50 with SMTP id
 d9443c01a7336-2f42c57f21dmr41485535ad.71.1796866869748; Wed, 09 Dec 2026
 17:41:09 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1791023194.git.tjdqudcks0424@naver.com> <d7e10b50556ab3b79c7132018249f6f7c608411b.1791023194.git.tjdqudcks0424@naver.com>
 <asLNxHYQ/xQ6KaWy@hallyn.com> <CAHC9VhRMCfahvx89HjSoHfyKR27swLdt2HZuM1enmoi_gxRyRg@mail.gmail.com>
 <CAJ-EccMjtVkvM5bZzUKDAPcOAKZbd1Lc59oNrW0U8m=s+4R9eg@mail.gmail.com>
 <CAHC9VhSZVo-TMR7Z9xM=ECVB5xFZhdnHK-OHpE_i=1g4dhTfNw@mail.gmail.com>
 <CAJ-EccMqBPQatR1m_cKikB1K-b+XTLb75zGANFk6z+rzbp3Spw@mail.gmail.com> <CAHC9VhScpZ-Jg=ifwJmy3rz_Q+_3fQa2+K63ZkzxxyBrcRCm3Q@mail.gmail.com>
In-Reply-To: <CAHC9VhScpZ-Jg=ifwJmy3rz_Q+_3fQa2+K63ZkzxxyBrcRCm3Q@mail.gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 20:40:57 -0500
X-Gm-Features: Aa3M54ruwVKaLg-pKBApHvOHOvaKPrRiecsCtTmLwFtp772i1K5bQKFH_84RsZQ
Message-ID: <CAHC9VhRXAF_1c708tPOs0VjvT+Mji=mP4xPa8yg18aGSaAucyg@mail.gmail.com>
Subject: Re: [PATCH 1/2] security: safesetid: use real GID for GID policy lookup
To: Micah Morton <mortonm@chromium.org>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, tjdqudcks0424@naver.com, 
	linux-security-module@vger.kernel.org, James Morris <jmorris@namei.org>, 
	Thomas Cedeno <thomascedeno@google.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, security@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:39=E2=80=AFPM Paul Moore <paul@paul-moore.com> wr=
ote:
> On Mon, Nov 30, 2026 at 12:40=E2=80=AFPM Micah Morton <mortonm@chromium.o=
rg> wrote:
> > > I guess it's up to you Micah.  If you want an excuse to get current o=
n
> > > merging patches and sending pull requests to Linus this would be a
> > > good one.  However, I also understand that it can be a non-trivial
> > > amount of work for one patch (which is why I made the offer).
> > >
> > > Let me know what you would like to do; both options are fine with me.
> > > If you need some help on the administrative side, e.g. sending stuff
> > > to Linus, let me know and I'll do my best to help you out.  If you
> > > would prefer me to include this in the LSM tree, please reply with an
> > > ACK tag so I can include that in the merge.
> >
> > Thank you! Yes, let's include it through the LSM tree this time and if =
people
> > continue to poke around the SafeSetID code base and send patches I'll
> > resurrect my GitHub SafeSetID repo and start handling the pull requests=
 myself.
> >
> > Acked-by: Micah Morton <mortonm@chromium.org>
>
> Sounds good.  Are you also okay with the selftest (patch 2/2)?  If so,
> can I also add your ACK to that patch?

I'm going to go ahead and merge patch 1/2 (the fix) into
lsm/stable-7.4 now, we can sort out patch 2/2 (the tests) later when
Micah has had a chance to look at that.

--=20
paul-moore.com
