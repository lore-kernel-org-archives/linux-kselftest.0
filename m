Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500393;
	b=2ggFQtIaoI5wVm6//F3S4nVoUZupVfDh/aSnxhJ6AB01Vgv9jBD9t3H6o5m+0uU+LFSC
	 /kZcZY8VUARSQ9SQAsWzLKSvj7GHbadgGXvYWuytcHl1vBci34uoD5qCq7YpEsrS8/H7s
	 2dWIs9Txiv/HER/cyo8zScAHX6nSlbctDKwFxBQbIl28nPgPQFyRxLfeGw8GJ2QuUyBj6
	 CYo0q9DL7ylokQzFqTnqZyFOibGBCXd8Fg6f13a1k+K8ZvEe8DFSyNX0FIxg85LYqZxSl
	 qkYO2EZArqVdAr0u4ujVkxN+V78CYDGBuMzyFDBCLmwDLpg/mfh5OhWLHdPxd/kpieQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UOTvpemzBzAspX3DdYzNE6r2X/UvHltJxcN96/RnTCw=;
	b=UePb6XjzDefs3mVZQENe0Q7mN06+8b2R+yur/XfZfMB4og4etxZ7QcZf3MsN20Y77BEl
	 tyyEdfrJiK+l/i86lbf+T9IZ/LY3u3DAEzH2I/3x/l4ujPvu5yl40SWJlNSFHyRv/A4I2
	 GyQUdNqEVwOcK647kMgnpPx8KHrEw6JJz6YRusAhJEWg7j5nd3sdcDVO8//3qOJbxRYPc
	 I7XXlrAI69NKtRaBeIpZKrZezXbAJvC95wUiQAeB7Qccdrlm60NbCXOj8M73JVXlq77uU
	 GiZdDBOE52I9ir1QV0YhSlHkXpaYuRE3my7SLVdAbpSIrBuPhhTSRK2sjytLJjurbmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4SFKe6a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25349606A333
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25349606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4SFKe6a
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680a630db55so67732d50.3
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 01:39:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797500392; cv=none;
        d=google.com; s=arc-20260327;
        b=N4FVAAN4aRpht7CCWBRtt+4DNHSB/IwcWp6K3SYYD13tQvyAKdmjIT0JV/1HxZgSWQ
         vAPjuxe4YPJ7mka5w2Eit+kuPm/3jhTEFXRf/n5nZPtEQhN2b/odeZhPKZWrneoIguKm
         Ugu3z1Bpn2zRhMMbVL4EyxGl8IM/6cgsZQo+vVoM1CijeofS9z1aXqyi271plr2Mjatn
         Ud5+x0Eh3gc41bwMh7pVb+F23YDdj5ifYupWW4xbVqAWSJCnau9a/9XatVIKDDnJ++Mq
         vEdmS2nznIIeXVY0al4Zd774Oc4+FLxvgMFG04zeEylp0hDemdwD5aGg15zac+pQx5ug
         5OBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=UOTvpemzBzAspX3DdYzNE6r2X/UvHltJxcN96/RnTCw=;
        fh=WSH/gyS9t7SMcMetUdmCkdJgCZ8p+40kBAq6KPCIouI=;
        b=atHx80lFOJsSQS3Bx9x1wdwDZg3N5gL4H7U4EaMJGUk4mCvJ69Nd2+MDZEr8QguHtB
         g2YiECJdZ+KGwelFqNljU7bH4IiTFoOYHazuhOWIq5Hl3yBEJdynSoTFpdwBN+MPn5w0
         D0+IbQpuLL5KfFB5ijzofrDAbHe2lxqPlE7iHetfktkFSpRDN4/KsBrU1Y0SGTn8kI1w
         qZBasU/6Q/dYTD8tA46hreOkUydp9wfAwB0d33VTwCTE60KXl5u1P3HBQiuSIXpVZb8C
         50f5+rHya1AF2TliQfhELHpRS76EG5DzhFmRXYDhApfPHkf/zDB+XHMFY4fhEvRNrTjY
         vo4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500392; x=1798105192; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UOTvpemzBzAspX3DdYzNE6r2X/UvHltJxcN96/RnTCw=;
        b=i4SFKe6ahghsRlU5Z9ZmRg6NhyaL6d8Z87kA7M8XwA+QnwAzLgyhEtM3ODcthZg3jq
         29BEEa2y4GWeVdE3uqNjXj4SAisq1uRhT8Eg0edcsOY8zE15WLnxgOsp0B/59ipWYOEC
         R0UObnNJEkR3Fwy6c5eJOX+uA4Hu0Ck10BjlKmRZj6ctonlbhhX0wbchvAIHQw2RstXx
         0Y1sYJ/WQUtBpDCKLh0xvoeJbVqydmSctDVobQ0vShvBlz5gLUBWqUb9jqmAkpN2+hd/
         QCNfomIs3Sdfvt8aZfnVo1ugnKyRQ92k0/BYgaumd1hKHl8T42OafAr44UcczZGs0cw2
         TDKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500392; x=1798105192;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOTvpemzBzAspX3DdYzNE6r2X/UvHltJxcN96/RnTCw=;
        b=0NZSUoyrt+OSy7gJmWgOwwrF1/GdTkM4+hf1ABAX5qhFh5yZmPpGmrtAkZ/LPcfKDG
         D1z9Ndh7x0jWyXASfXhRd+Xo4k+d2COHCcChGUEPTmTBPnGREB0jl550fk98JcAcnepz
         XSopsb9hhWPskrRGBilYU6s8sn8cGz7cmqXeUE6T8n5Ve+cPAcpcC8ieIt56Z2yNpf2K
         HspReOP8WJaVE9pkTBLFtmLVn6IpyuwEVA6hi+mEwFHswCHqJzJkSjnFsv97kI/kHwmF
         dkBCPqYeEqZNbVGIyM8xTLm7WkTxxVVSwea+wx4RiZKfixS3A7IOoBFRiJ+Ab5FLXTAo
         B6zA==
X-Forwarded-Encrypted: i=1; AL+hErEqb3cQ0/18mjmlSiRQJ0y9xK8T4opgMPz5J2Xa9qRXh8fp/jCFSDqvb3HCGm2CUttMzPsAQMTrdxpyJQUQi/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7OW/ZMb0yjiEbq8MX3jhLDnd1AjRkdrltExjHyTa3nodrwHBt
	Al48sruFtKvJCXhzyZg1kwmMrhI2wO3+e+aBKDu+tO55WB8YlR41MGeKG9IMxYuQnZKe7d8XGHD
	YEe5c+1+rKluehh22QKFl+9iloxf6wLU=
X-Gm-Gg: AZFdTZdLx+Ca+BHkmpPbd+0kKNDAJ96ZPEwWrlRJFh3GuWz3l0OD09n+F9p61CamYpP
	3IVtPHJAmPYP4esAnHC4tEAW1jR5WGtrf9n/b+4gb+qp+vLzJ8kbQLu68wPmPbXm+gslNl6Nuca
	OUgR+zvFZg0PEKYcNgJU0vSoQtVMQK47dDKyuga39xFtPoUP3saRVQYc40e1iJTHL6DCb+7b+7b
	ri5NkYHnUTpCA9wH2ncXI7MME/A55gt7K4lukaeoutm2cRU4tkAZMhwAfuql8NdOt7IoZ4aiRhH
	2F+7JnmhhZn6EMAIsuNxv0ucL7s2v1jvRDtZeKYbR1UyZXWRFXyutBLibDkAYdjspQQjWbRgPuo
	YRIl57Z3TdhjQtSVsUbt+XP6y63j0oeOZZXSAkOYWkYgeBBCvnwqfWrS+/i6sg2zJ/NXKHf3FNE
	dtVA==
X-Received: by 2002:a05:690e:190d:b0:67e:47eb:8f80 with SMTP id
 956f58d0204a3-680bd624abemr831855d50.5.1797500391901; Thu, 17 Dec 2026
 01:39:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 01:39:50 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: cecwxf@gmail.com
In-Reply-To: <CANOyQmG80mc7dde8xLatT0K-NQgjAGQE3hExojwHan7O1Lvxew@mail.gmail.com>
References: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
 <CANOyQmG80mc7dde8xLatT0K-NQgjAGQE3hExojwHan7O1Lvxew@mail.gmail.com>
Date: Thu, 17 Dec 2026 01:39:50 -0800
X-Gm-Features: Aa3M54qJsGNEs7PTnl30w3yG65BDvKt6Zh4hR_5335Q36ua2r0poe2ItE4IDFT4
Message-ID: <CALp19veX7GG0mgHnGQfK6La32zxf9qQo_JwL2xkoN6h3a-a-Cw@mail.gmail.com>
Subject: Re: [PATCH v2] selftests/damon/damos_quota_goal: warn about untested scores
To: jm5905938@gmail.com
Cc: sj@kernel.org, shuah@kernel.org, akpm@linux-foundation.org, 
	damon@lists.linux.dev, linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Aveline,

Thanks for the reminder. I'll make sure to leave more time
for review before posting future revisions.

Thanks,
saiph.wang

On Thu, 17 Dec 2026 16:58:12 +1100, Aveline Noir <jm5905938@gmail.com> wrot=
e:
> Hi saiph,
>
> On Thu, Dec 17, 2026 at 4:51=E2=80=AFPM <cecwxf@gmail.com> wrote:
>
> > Changes since v1:
> > - Warn about remaining scores instead of failing the test, as
> >   suggested by SJ Park. Drop the workload exit status check and
> >   the Fixes tag.
> > - v1: https://lore.kernel.org/r/CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0x=
iuJ6z-V0uUXA@mail.gmail.com/
>
> As has previously suggested, maybe we can leave more time for others
> (say, one day) to review
> and comment before posting a new version, unless there is a particular
> reason to expedite it :)
>
> Thanks,
> Aveline
