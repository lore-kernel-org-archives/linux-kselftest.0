Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934741;
	b=RgZTnvSwXPU/fyJeAtZf/8hRxUdXwNkJjqKQCZ7q6T6sAw1TYpKkT6JEfDQL14sa3p0K
	 P2VIUXngANKVrEPHLrHIokV4OLGCuquIshl+VM0ZC93ryaQd7zAeqRRqtv7cSLQWO0sg0
	 Sr4gK9UuwQv4GkaiUJV2TEdK3sSuc9RnPyxJpQ4Q391Qo4Wv0VdBKw5QuxMRcAnTOsO09
	 s8hD9ZkCbE2p+wDoBDiwFpEBSfBvN94YpxwJ0W8Cz96VxE1HH7oxyxtU6WAdlaD0boy2M
	 QRY1QXslSriy3FvJOdesQTZa1PAgGXjLuIekcJvV9mocgUwlZF7AW+XS22uYlYOWrYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=IzVtVJytDrRIYygU40sD5DKYPfXuu76qPMdeLX4lDwQ=;
	b=147djJWGk4FvYqFV5retjDvK83uFrZROhwPnCDThJYRkVTGTwEmAkY6T1b82zCihglXP
	 3YYSnRyQGw/UyPErZKtPGoyxUaOwWI4//fbAp/CWgicOZdY27BZwU+QTMUT1Ag5slFCLB
	 YhnvCfkY5WUA/Jb2kuPLJp4aY0R0+e3ppciGY0V2EZyUjDGrpcfvBgb28vOX7FW7pnGP1
	 gY6bgaShKU00+HHJt/hSdjGmoovVYvwfWYBa2qzyH+QdrJTaqpKaH76sqbuF5ih45Rkug
	 ewT5jKzYTy9jOICN+r1PF1yebR5XwLo3mutJohRMInWaFQN6TTNQCchzVpiNt6NwQbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bAMd2TI;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CE4606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 20:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1CE4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bAMd2TI
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5eaaa9b1591so130092e0c.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 12:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934740; x=1797539540; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IzVtVJytDrRIYygU40sD5DKYPfXuu76qPMdeLX4lDwQ=;
        b=0bAMd2TINoDMqvkI1otIZtb635DGGM4CeaROQh8OSZy/kt+pDH2ugBabw+drzFyuDm
         cfc4eauUqJSw9iFL9rjeZ8LkkEqDzGryGck4765lSg10Tzo4QWPQXCthZYyxagW6iXuG
         koJscNPAigGL20ZS8rKwbXv5YKnLQ9WdlrOVdoP38qOJUEBdYdCWXi+zz+osMDj5LtER
         5pgGHba8IjzOQ5eyAnMPnb/FsypOtc9eVrkoUUNgegtYUuaQQ8BAUj8IkfUSb21QT8ri
         iTsb7NY3K/zeuFTflcNDdZU+O9BXpOd8x5Czmh/A4ZKs7D2GS87iRx+WiJkbqhEzmWxX
         B2Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934740; x=1797539540;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IzVtVJytDrRIYygU40sD5DKYPfXuu76qPMdeLX4lDwQ=;
        b=fJh0IYLSKw0i7fjJa3RDn8mx+bk4B0+3ojyyyAmx8VsWe/Iq+VwpZrlO5ciJJNiWbA
         yohUVxjhb4/uT1hUOEasyGspWEgg4c9EQllw0JDZqlJaH86hPQqhZo+7INp4p/dk/p9K
         1ZYPRuLe1hMDmkhRjdhZf6EPTINYMz5VNmjHnRANUyZu3IblejvuoaWG0yedJKp12R5Z
         r5PiWki+Vm1hf09i0/tzVtr1KXMQRQ0Z+TUX1IUm9iLn2RgH9+x5Tu45eYwmVX39W2gX
         wejonYpgNgom6ET+8lc8NdA5DNC3b2gW2r5jGoADCVTHPl5/nn9QSohihuYu32FkL60k
         +PMg==
X-Forwarded-Encrypted: i=1; AL+hErHQv1Pst1+gWMv8F0PtoGzGxpOTm2iLunGzxt3bxv7Spt8Fjl1JFTsVEBK9jCdlH8wZ4v8Fs9bFu1kDcaGAlLs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsA2DT1UVq1ZWjuWiWDihbn4myNjDuNcKaq2LLGikxf9Dh4tT0
	NW1uppwqy9B/8rsfafrL9OEZDuQPgZaz7bfVOAw9/gqk1CEImxCgZk0g
X-Gm-Gg: AZFdTZeqIBQxj8FWetkfUSn69KA5AizJz8zXQO5AqS5S7m2c7u+Sozd0kVnQVH97UHF
	hYBmGSSYZT0FR+a/07YZRNTY+JtKSNl8sqZeF6eXfwYpykdufek4sqvFJtI/dHo1JXrzzpFo58X
	p0kcne58eBK61DHX15m85F+Tsfhdti2n/ohSB90nGupI4axzyGCOUICAvmIQyvvowYpPIacS62k
	xY8tY5lOHBX0M/wgQ6SGxBz9OEfqiXEGzQ7aPSQ6ewcFofw7pO6+6CiOp7niCEcDlfoCnzvu80Y
	69wX/5utimJ5HS0pG/wjj/Kf9n7/9cbHv3+S7xM9sPWOYDnc5mzzmjYAJBsmgG6AfCaBEookYHl
	zARKBxqDSUgRmz5d6/hGIieMabt70zyN8KN6w5fBhOvRjlDCy9L8Mqnk0+wgMEHxaQbbiOV4VVy
	u7DtVuMXHaTMEqjZtC4txL9+aXHnnhbR7SC3S/GHciIQyqbTdHmRDyQoXtSgLR0L943dsmfEtBq
	sbBO3t77F268587DdLh1hCI2MFUMr7mTDvlNgfEXCdGhxd1eizGa3IcsWJtG7EB9F21z9/c1WBi
	LDZhev1JQn6gNPlkm41JMb50KCrIosmhBJMDRKeMrc/z79yrD448matX800gX0F9XlW9ZYyMRrP
	CXpi/vPVKKKwZflZk5jhKHf9CeGy2k6pLeBBHdL3PlR2tSA/26jTW4RE=
X-Received: by 2002:a05:6122:4faa:b0:5ee:70e1:55c6 with SMTP id 71dfb90a1353d-5f06747c13fmr648087e0c.3.1796934739402;
        Thu, 10 Dec 2026 12:32:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f067aca1bdsm160377e0c.17.2026.12.10.12.32.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:32:18 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:32:17 -0800
Message-Id: <DNHC7ADPQMD1.34XKV2842IJ59@gmail.com>
Cc: <bpf@vger.kernel.org>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <ihor.solodrai@linux.dev>, <daniel@iogearbox.net>, <memxor@gmail.com>,
 <martin.lau@linux.dev>, <song@kernel.org>, <yonghong.song@linux.dev>,
 <jolsa@kernel.org>, <emil@etsalapatis.com>, <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 0/4] libbpf: Harden BTF parsing and btf_dump
 against invalid BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: =?utf-8?q?Mehmet_R=C4=B1fat_=C3=96zkal?= <mehmetozkal12@gmail.com>
X-Mailer: aerc 0.22.0
References: <DNGTB41UAI8Z.2YDS0R2CQAY3J@gmail.com>
 <CAME-iFLKW9L9AJ_R-QkC51wBzC7Ak9XYcpnAFH4VAcadHMNsdA@mail.gmail.com>
In-Reply-To: <CAME-iFLKW9L9AJ_R-QkC51wBzC7Ak9XYcpnAFH4VAcadHMNsdA@mail.gmail.com>

On Thu Dec 10, 2026 at 11:51 AM PST, Mehmet R=C4=B1fat =C3=96zkal wrote:
> Understood, I'll drop the series.
>
> Andrii, one question before I let it go: btf_validate_type() already chec=
ks
> the type ID of FUNC and of every FUNC_PROTO parameter, but not the
> FUNC_PROTO return type. Patch 1 only closes that gap in the check added b=
y
> 3903802bb99a ("libbpf: Add basic BTF sanity validation"). If you would ta=
ke
> those 3 lines on their own, I'll resend just that patch; if not, no probl=
em.

No. You'll get banned very soon if you don't stop this spam.
