Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797374789;
	b=eXIjnKxJiX54Bo6GXvNbmeZU1kxKg817zUL0Ch6MIK1VLsMbFBTextKwx36G2Ig7BHOl
	 9baTeLTRADAnXBq/PkvzNeKxbqRO149m83bprlO0emclSTWTTcILW0FnqI5OHXE95Qcy+
	 9CdAB4tLNeUhHqKZsMj5xZI//MaPhTbYaHorAsB2vE/h9ZCpPvBvcQ8wtm66O85ir2CbF
	 uDnwGN5Qob3Fr7XKmAgMK8qAdMseaKYWTNTsVQMy3WGVjkCutBvnz2fpvmOQgWyea4uC0
	 qgajEkJ2EB0GmAi2Yvo496dC6LVufUnS+j8/hAwacumPgcrQmpM8121S5uzSqWf6vDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
	b=Pu/lCr4eZjfrzmSvcXRnhO8UoHISWK0MoMdoKzBUqT059eA4k3rEqC4PbWZ7vMTj0pl7
	 Jcjx8alQDJB4LRgNhviqd0gk31aeZKrXH22HIr3d4Z58KG1tXvEI5I9e4vKLvm9UHOEm+
	 Pcg7M0tExhBYY18UrSzVY3AbwReojpPA1Tzp8RqVSkN9uEzP6Jlt8zwCJlBLSEtEFUNLE
	 cvHvQol/wNknNZkWOMMg9L8BNZdIXY5EqoUMnfsX0IMWM0pFOO46qqWgybw8bJ9VZ6h+S
	 yh5BMsGhR3EU0B/NMvVyH3KWzjxEtNuqJUCnSAAsAGr3cLJD1auhO3VZUbje1bj34RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nnce2NG3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC84B606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 22:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC84B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nnce2NG3
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67bee1f693bso1012194d50.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 14:46:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797374788; cv=none;
        d=google.com; s=arc-20260327;
        b=KBVtFRhwR7Oas2bo62Wyf6EJLPMtdUNs8qMZ5iHRMYOlpP/Ec35iX8r/z6DNnDjO7Y
         Zw2V954cv3rv8si/Ile80N1oGbWBlKk8a3VNXxPSRZ8CZZpSd7mO6nLyW5pJ2x8iBpDr
         KS5w9jS8HaXarUPDqL4xABYdu5siPOEb2/TBD+E0WTZsfeLk4oMdSxgT8si5+x8M9ysn
         OR0uoJu3dlCLvG8kVh6/34vm9Sq39oOs+Fdy7B2pORn/zn+Langko7X7vs4HDt/33NFt
         wUiq8MHXWP83x6XzFSnA3kVBZz2fEA22DQEAKR4xAY0Nj0zSvKQNgNLfv82beXFFqHg8
         uiZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        fh=56pbJo6kmvPNfU2b+edLTcuqC9jWSFDY29ipVgptSS0=;
        b=LwxXqDdeD24L9olnZi9GZeqstRGcl8ohj7G1xmVjfJmcuCPWGDhv4jEy3/At6NkdrP
         FTAjd3n6PJJxuQ0NjvFS+2yNgiKfaFl09GzaFAupNZjlRi+MY/YWkHsHGn4gfSYS+C7c
         YVOzRUSkhJTXLdOCcb9EKiNW2m62hobK6DI2TeEKK0jAwCkZjEiyFM5IoVZ4nTC09gRI
         mbSurjbWYEqb1ohdmzv30NXi4YFZGI4E3W5dBOC84aNHRbD8ey+lIsvqj7P2fvl2RdR9
         ycWtTG4F6AEJV35Dm+mp8Klv9iANzkY2i4xL49OtY6gk7rXurgueMchuAqLm58eHOQYv
         ac6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374788; x=1797979588; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        b=Nnce2NG33LtMraOG7wi2LLv7RGVujbD8wLAET0vDhbT9UvJ/ydZwS5EI8U4sKEqsNI
         128GSQ6zuFfVm7QD9qf7DoJbSyLEBog7Qw1oTiITms0LJnofK9Vt5tO612WBYFUZK0zM
         vq72AZkhttbybYD+rNOcTqqdAnNoeshMYakvVL+0NTHta8XjqOWHyfp+hzsZWb5dagQf
         iRUi7iEqIgCxhKvw0Lyzare+FbFEmjh3cSA49mN60F8iVI7sQuby99aC9E2C5FZtTzwV
         H91STKTwmkbjy4pKJggC/CTbFPjQs9vzfCEnzO+3CpLEHJHzDalqdgDaE/gBMawoLmqj
         92hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374788; x=1797979588;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        b=KRhATchxe+f1dKojkhoNjd7LmFuI3OlZx2KgRNKEGMQqls7kW9RjG+iQcWmsmwE3tD
         yVyVJb4lp+oyQ8Iz29kBjhUfmKrP5k5EA7V71zEr7jN+8HqdHWkHNPDaoaWln8Rwp708
         UueOXfaHgJZ6VA4zVMSQMq4XcHW4FrAu90P8Ohs4I18rlDfdvfsdkHn9ezy1bm5JfnL3
         mTMOU8glT3DE4OvwNAI/A+TTAUUMgdCB+T6JmPgnVCT/84JiPsp5w4uriwOZ6nLCgnwv
         0PthgvO+49rZolNJkrI2fZ3LxZJGag4xLm8vyjR6btRjQ2pMCTO1W44yqNtNF0R1wW0b
         RHwA==
X-Forwarded-Encrypted: i=1; AL+hErGjv/VQYkZXsFSo961bI7J7Ge8U/fv27gyVCUmxEjgg/tNbr9Jc/xDFbUmMa4pvFUfcmvh2XlJxjsAT3aOx9DA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOVEiQWsTTLo+YDZwQisOqkqJS+XColdPfz8XitXtQfZlazfGg
	igNgeGipwsghOxISSuBTrJ/XgFH9T5TNzYkBOXPAlS7oCNWTtmOa0x1D8y3RdwnrS6ZVavVlR0i
	o1HhRREN8icBt2+Qgq7cr/RKl3fyOGKQ=
X-Gm-Gg: AZFdTZeaTnobucFmi7/auHE6jxD+ixHoohxEn2gThdfG2XeB21KtW2NY4e8TPmqbAjG
	vLPCfrKk1XiWm6d87iawsyUCStbi4BaY2qvPf+/DeMzk5g1wLI9/hr2zmnn11/2jNrAUDXof8lX
	JRu9K4QFbtovQpkczVDz5kLk8Gq9yA+seOlSAw88PLweU8U3k8DvhlX0laxWVAv9nmQZdOpxz8e
	SiY0w+7KfM4S4WhaD+G41iVD3yvTHO31RvXm1ky16IvFs4LUGi/7UueFB4yqlfvI1slrtj3ytgy
	gHHIdCJ7sHvCoYkkqkZqtCbCdeqrqGZgf+8WXFHCm6dm+Jog45YhqzXkWFvGB2F3O6wjacqWuYE
	vjYvOj6Vklu2+V9fDTtHnDJFN+q5oLtchfcR9ClW262GewXnMw51PN6wof/C9GOM24lhOR8nA13
	tDiPIZyQ==
X-Received: by 2002:a05:690e:47dd:10b0:67d:eb6d:7421 with SMTP id
 956f58d0204a3-680a45206a4mr191869d50.88.1797374787849; Tue, 15 Dec 2026
 14:46:27 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com> <20261207-tweed-excretion-df315bcd8634@spud>
 <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com> <20261215-handclap-choking-96fa99fa0ca7@spud>
In-Reply-To: <20261215-handclap-choking-96fa99fa0ca7@spud>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Wed, 16 Dec 2026 04:16:16 +0530
X-Gm-Features: Aa3M54rF5_6tZr_XJSdDAuvhS26vbrp3uuY4ktxxk0p8tO3mKxTyHqaDUVmkJOs
Message-ID: <CAMFFDGh-o53xgBtgikKpHm4B3NE-cB2aWcxgpqixmBpcrofcHw@mail.gmail.com>
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
To: Conor Dooley <conor@kernel.org>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Secondly, this is fine to keep if there is a user and as required if it
> is always present. It's actually preferred to be as complete as
> possible.

Thanks, Conor. I'll keep aspeed,scu required in the next revision.
The current lab driver uses the SCU phandle to control the CM3 enable
and reset bits and to program the SSP DDR window. I'll explain that
in the binding commit message.

> That said, if this scu controls the SSP, does that mean linux also
> should control the clocks etc of this device?

The lab driver starts and stops the CM3 through SCUA00 on the
B650D4U. Those tests used the board's existing boot-time clock
configuration. I haven't established whether the SSP has a separate
clock gate that Linux needs to manage. I'll check that before
finalizing the binding. If Linux needs to manage a separate clock
input, I'll describe it in the binding and use the clock framework.

Thanks,
Prasanth
