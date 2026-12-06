Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566868;
	b=IPZ3qNVinaCfVo6iOLFIYyABHMu5zzxVjq6qoCgVfZPTWz4duftgDvMjaq8SBGaRNoHB
	 SAcW3F1pnYYtnowOqETqhLDd1P5SbReUvQgs//fijQtszlzEgJ6kgnz+jJtnFvWarfa5N
	 zo5DGbxmq/ktiLFPK7/qJt7ZZ7Nk14/Y5p7E6qPsE7FRVE7/KVrapVhP2RWLe9FZtda8U
	 8OJeq2ge1clzfKuxiL4utybXA7Hm5ilFZ+FHhJGvavbK7LgTJpWWvqhHzQzRSwr9RXftK
	 qfpt0xlNGLYWEmd8/hI6s0cknWMBztZLigU/cvcOodVB43mUKbwwF/655SAoB6D80UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i2QGHvO1Szt6VQhQxthbx4slXLgC0SNZ43fc6A/JasI=;
	b=BBe12hxYKHnr8yg48yfXLMZqfzJxIzPOZz18Cez/xbDklpH2q/eDpAFdq/x4Fnogetj8
	 xU5kjjTcF+NEoeQA1hlY1w+4zEmfDJLQr+uqiG8PJzjEHoydsYUxgb5fOwMOoZ49RHqgh
	 RGoxrCjH79YY6srMo9aHAvP4p82/6/y0XFa3yF/7Se817DVz9qoHaxc4EDMcN36Tpz8GN
	 IiKCoGZPesULYKScZP4aCdJgrxvm+uopMq+UCGiXbTPWwM0vL2QtNvJl9jhhb1+RQwgEo
	 KKxcr3UOB1PfX08jKay+kISWceDAmHzrAU+dddwDbJm/njTARIS9q3dwxAq5oeoTN6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6ueIJLX;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF235606A321
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 14:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF235606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6ueIJLX
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9495d543c42so228554185a.3
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 06:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566867; x=1797171667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i2QGHvO1Szt6VQhQxthbx4slXLgC0SNZ43fc6A/JasI=;
        b=N6ueIJLXlTRqcCM9rE+R8UajbwFcArHRDOSMi8C9gApYs1H8Gd0a5BONrI0ODiGAHP
         U8vP862Egl+Pt5pQLgZUg7XygSR2cP6AQDjvVZeX0Knm6Q7vdArVrNRZiAGGMOcNJcvL
         S+TsJgD4jwJ7zEnw9eB7zCM7+BaRUg2mIPdXCZzdM3wuOOMBvuAtqUKCvYGgbGNo919Q
         Q9LouJhH+1EXf5I0sk0odBTzREuIEMlmcZt8hdf9c4nnuGoH9xIf5I+ALTZOuKwnQkNH
         H2Mkdfcre2Gax4Vlc1GpQbLzRt/Xmo6CCvsCUKvEfhF8rrcNkzA3twceMnX0IgCRXL71
         KTOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566867; x=1797171667;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2QGHvO1Szt6VQhQxthbx4slXLgC0SNZ43fc6A/JasI=;
        b=Ps6AfEfjla2AHU35m/Ehi2M2dGCcIUrNeo0n1SQF7gSpP4H81GHI0rU9SdaxXWYm+R
         DIe8GpbmTjk3cPzCEUyVd33konTKYkUUtXh/A9+jrnImzpO0I77Z0aCPOCetN0m7ws7k
         v9FpjHpH0CjSP9yrWQIhJJN6+WWWwL9/gm/DFj53cVNoNa5NHWtF5BMDNvCFYL30FztM
         F/fIxqWSuTkH663bkhMkwTipT3wJ8HSuIuWMj2faC7zBmyvkmnQunLPlnUFf923rbIPc
         twnIIdJE63vFR2KdomdkI1sCQWx4Rr5xVx3/67cTBRcOmaZkCVBl/VndARnrD3fAVehH
         GANw==
X-Forwarded-Encrypted: i=1; AL+hErHQf/vPvSdIhjYretf111m4U0Vi7ZW6OnZkdoLw12NwrpSyLYNjO9wN4zLjSsP7nmEyICGJxZRc2FvNM6V9V/Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xGA38ckt9o2PASwmqE7QctdxtVSLRAahk/PMQofEONWcQVzbx
	bkzuWe4yvc98A/1d8Cb1vhbgmkPqbvz9gD1hIxsKxhSw6h7CMpCh0BeBCu74UJ9PaV8=
X-Gm-Gg: AZFdTZeTwgu+ZawjZ1SJRpCG8Qhdkcz5Um29H9UbEI3TFrGF0PuooEFiX6YMVKW1uEE
	wmcG9tx/c93k1Gjhl4qDzA1RFvCm5rmIL1gAfewW2ZENlNp+SZNfsrwEPZY/4bvcjcoIvIIC2Ko
	YXs56y7gUnv8Y8eONsk/lsd5zOnvhvDWyP0Eve8qmH7+HGchvTrwl2YP3UAGZ1P1auR9POzIR8C
	3T4dsBpsky8C1ZABLHDPrXayA5AuTGU8c6+3zwxcVaslyzW2BBK0sDTseN/20N+BaYuLgUhcdtg
	2F4ANoGWuIV3wmHyI1EtEOKKN5p7Jbxu4mWCJatNsWUITR1R0gwPiMtlcT1HYoPu7aSkQVekLnr
	gSaAvPt1kZ5C3JYFaernVJUVrHvLOu8/pH9je22dz/R2CrDQ/669BdDk99QTyGWOAh5hjN7cKwt
	kcpp8MHJeMiVj5IkhEpEVBLvjUrUroJse+iQfWGtBPhecoVndr+ROBzbWa2TByaG2oG/NM7Cz7j
	ui1qudtrkMRsQ+ED3Lv1l2q0pIylfQV8kciQhAn1nfh1ZAVDpcXdyVb77LLhn4REezGaFlUnjle
	521b+vKuED0IY9uPmSji7T99H3eG3YsnPOpH/B8pByOlMXXzyykjRGBcXKc=
X-Received: by 2002:a05:620a:4809:b0:93e:95ce:539c with SMTP id af79cd13be357-94a8268dc3emr1116788385a.2.1796566866623;
        Sun, 06 Dec 2026 06:21:06 -0800 (PST)
Received: from houminxi ([61.170.224.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47d6f9sm700965585a.10.2026.12.06.06.21.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:21:06 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: aconole@redhat.com
Cc: netdev-bot+sashiko@kernel.org,
	netdev@vger.kernel.org,
	echaudro@redhat.com,
	i.maximets@ovn.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	dev@openvswitch.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v3 3/4] selftests: openvswitch: add missing docstrings in ovs-dpctl.py
Date: Sun,  6 Dec 2026 09:20:49 -0500
Message-ID: <20261206141541.pylint-v3-reply-1-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <f7t33vhm264.fsf@aconole-thinkpadt14gen4.rmtusnh.csb>
References: <20260908171859.1967327-4-houminxi@gmail.com> <178906092280.219967.16432524038911632507@kernel.org> <f7t33vhm264.fsf@aconole-thinkpadt14gen4.rmtusnh.csb>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Hi Aaron,

I updated this in the v4 draft.

The docstring now reads:

    """Print datapath statistics and attached vports."""

print_ovsdp_full() reports datapath statistics and attached vports. It
does not enumerate flows; flow enumeration remains in OvsFlow.dump() for
the dump subcommand.

No code behavior is changed by this adjustment.
