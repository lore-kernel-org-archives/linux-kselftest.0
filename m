Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374901;
	b=I+0aB2fXbD4nRpKN7da4NVNUU7TmJ4c5Q4vJOOjiqSp7DuG11SfgzxLSPff1uNgC/lO2
	 p5SmMoRJ3kZzYlhU5d9bF3rYmtRvg4kV7icrIH1poEr/gVY3566glHfGl+qtOuaX+hGp+
	 QdnwdhrkcuCuhkZpQsJDgPVOb2Gesv7A/+Qv1rOTlc4nqEGUdJIk4Bqfcrh1TKja3DiKd
	 TiOlXoBhsWRsCDSQIa1DAJQpJVC5+TUhngmVHR66mKT4+h91aXwcv8/q/uNGh9mzb1+mP
	 H44jZ6QtymUVG2HIMN5N1JE2oEtnGmTvxgKmMgr+pjGzItgnEGwqaQvGvRWcROMUuVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/7g8ATsgmI82jCzU1nhafunOYjF2hWmxzN3NEsNIwDk=;
	b=RFFzmkbFri4ux/Douj6bW9T950zGUsFXaBT+bmptaJ2FE93X9h5kGRrOmCcjxVNFMbwo
	 RfN6g5DA3x4IivXGtHBA9VgNI1L2LrmvvPRQyfjuqq7CN2lZCkQj5Z/enrdFSsnxGT9M6
	 UwNevt9+M4REcYs9UHCLzvqtacFqkZHQQnbRY1QKJ92/Nia79Np3A59Zk8z3g70JUDjy9
	 7mc2MZJBvg0izMigRWX0xP09IW/AtJuw9xfjtBFIVX1lRjdiJhWLFZnKbtlyfmGX+rmZ6
	 w3X1tm8grTKeG8JP0R+YUIIYjtarkZMN6KUMwsuesZ5grXStZ/Th591FS9Ep1Sl4xyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VzHgef3y;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BCD606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 12:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57BCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VzHgef3y
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so26887595e9.3
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 04:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374900; x=1798979700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/7g8ATsgmI82jCzU1nhafunOYjF2hWmxzN3NEsNIwDk=;
        b=VzHgef3yvndbEL3bLtbC+kM8VWjrYr6VqOmQADUAkl0jCkT4D0x/3A2TY85pfVp1XU
         Mni2LrCDfo8FYN2oXmgDHnqVPLHTh6xExSMUvvt+bDM1bVcuZ4N+LEA2BLV7p/lmCaB5
         aLQoCspubNi4rT+Ri9YnpVgR7Ui/sIQDL4r7ZNd7n7pnoeR9gZ8QnUrTsbgwVq9yYQR5
         W/Xp1DwQO1jrLEAPoR7bfQOT99kuCXnPpNxKwAQtoAlzYKZiOtSlXlp/I42L4JRnw6BC
         5FVIoTS8zpzDGTvC2qn84Qasyzfsh8itkywg5o10BOKXgmcVS02mDizQQa8CHOTQ85wH
         4pUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374900; x=1798979700;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7g8ATsgmI82jCzU1nhafunOYjF2hWmxzN3NEsNIwDk=;
        b=iWAIz40rcw50HN8upQq10/1snB1F5VpErJ2rs/luDGHOlVujj52uppx6nmflsqLijC
         IWkXfU7useiragJD1U7anIHGqfTPCPD53yuN0kcw6m9vYEqA/cTsAmZ9N3I7asdAQOfc
         S6rckfrHCTzicFb6arHT8ANj2L5WgDAP0CZxN7Ua5YPWSiRljAT5A571ol/fwuXRBKaF
         SJRkwKlWKNxE9Sb9mKOMKOFailOVk5yevMJ60ZXPB27/txC/Cub37FCIy69ffvrPYqbt
         EUrg8b6OS1Z1P1+A2dvgWbPgCtoguNTS4t7Nq6+/9QXX3AeA0sJlA3vEkBj4uIiAuvQD
         pkHA==
X-Forwarded-Encrypted: i=1; AL+hErGrxp/TI4ihv3NpkT9OtuIFaTWSu+XU3lJE0pwgrCw8FY/uXOT/4iourI5ZOwzXqE5T2a3qGnFJ6xupLA+Omrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6cHODdLc+BrjiMGFUe0Dhaxz0uwL3ZnXss4ymePKQcJZrQASB
	j3T3x1jV2ANTgHZI1ys7k1v9HOVjWTenClOoar7womtxkG9bzc7X4TVqowx7pwS8
X-Gm-Gg: AZFdTZcfhG2ORnTadM2/7bQZJjX0SsNlYLYbMpir8qqHEynELNDluT/POPrCKjc/kv0
	jLiIf6OZJgtTuEuziuSpDn31UbpiUdK8/494DjndxCN4/OSX7+bD2KBBuzV1xEJyO54bcuPwn0n
	xxxM53RWESGqIPTqu6ql1ihyf+MR5GnUP5s/FCJLNYErkyG8UpZ/VkqKtpplzVPbeFQwAHi3WpR
	IqVLTMwXr/CDOobwUPZJpXiERUbiISXAIDFGjU4r+9yMdKxMVipmZvRSG3GYxpDOqNpf5NgeGwS
	bnt1cmCp/V8Gi80eRoK+nXeMt6T3CtNTpjRFjU7nfQmRDfwNbbPyx/pRgUld9ahy5pc7cQ84TFE
	+7oSwNxkkNiYAkYTqqTRAUknXrPxsLXQU7L5JzFN7sM8/5mVzmL9lJeDN00b+OqzrT3gUEdRofy
	BKHNb9JZRVlhRJ6Xkzd0QVz8PMkmhtsTAziJP7/xpC6r/4yM+h1b6JwKxInF6aX+MfXB+BtuK/Y
	FxopKhpPNCFtI6Q8Q+tFWonWT5P5CxPq3bijRUza2OPnmjS6jD2XuExiABK+68TNCVHDOwmdjCx
	C0uMcMRw94TQUv6YliS+aC+/t7bqpw9jABlNfwo9DI72TJNdYXsg/u2Sa4Uvdkw6F8UQUFB1i0g
	JuNUgONS0JTM=
X-Received: by 2002:a05:600c:a08b:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdcf8d692bmr265554775e9.19.1798374899681;
        Sun, 27 Dec 2026 04:34:59 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm436098845e9.13.2026.12.27.04.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:34:59 -0800 (PST)
Date: Sun, 27 Dec 2026 12:34:58 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>, Willy Tarreau <w@1wt.eu>,
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tools/nolibc: fix strtol() endptr when there are no
 digits
Message-ID: <20261227123458.616728e1@pumpkin>
In-Reply-To: <5351a421-0a06-473f-a97d-8466eccdeb15@message-id.t-8ch.de>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com>
	<20261224110815.3d13a9fa@pumpkin>
	<20261224121351.2748-1-danishkhateeb03@gmail.com>
	<20261224150233.07b3d84d@pumpkin>
	<5351a421-0a06-473f-a97d-8466eccdeb15@message-id.t-8ch.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sun, 27 Dec 2026 12:51:59 +0100
Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:

> > That will also solve the problem of printf("...\n") being converted to =
puts(). =20
>=20
> Which problem specifically?

If that happens the code fails to link.
IIRC the solution was to define 'standalone' - but that removes
all the compile-time evaluation of the string functions.

David
