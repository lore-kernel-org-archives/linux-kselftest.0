Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098799;
	b=KWd7HtGlDfg4z1q4PUCOclmu75gggI45aGvzlTf9uzStcQNljX5tVd8mG0GkXuIAchZC
	 bWY+YU4kkcwAY/+BITsJp9vfZQTp2UhqYNKRQVIjHsixIUyXZoOdeqBvwT+oDgUm/UdY/
	 Mo7TfHt2sFFrjfGV073uLF4A8XdfDBuxLGPpIg0sbWhFJjKaOEzIl7v71Y+AUImWUfB24
	 QobtlPBnh+OqzCpzeU4g2TaesA2MfNE7UfVnIbns8900BbsVLRTIN3V4jv4VaXhKxoedn
	 Q4SlO8iogO95P6ZUxv3Q/D4ErLFkhsPQZQrMHXlPRnlUVT2yeGSDaEOOUReiNd8b0gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i2eBa82A7LrAvNsFeBQSeFGRFRLF9ivKrSwzJBQ/9R0=;
	b=BKt3URWiC1Vlb5BgDYQfYV0G8rssZLiF3AvkVt678H9svf6JLNWhfdk6kMZzuycJ40Ns
	 ecxkQ06bSk8E1MJFH/Ab0zam4gr8wD50huXqD3yQ56IWDuwF5uLrnSTlfSUxwOhOkl2z/
	 4QW9asdEtkshQ+ROqYhvFuO7KRInzf//Z5e0z4nVw3iJvH0YosPcGKYBEXfg/S+Cuwavc
	 CqGt1StHuUycPMTCYnCNHXXBqErAzf3NOtFVsWCenJtjfcGd8d0OCI5VJyoxEpUWQqriP
	 Vn+MMCuPbTczmSFTCKn/OD/PpevAgVSI1inu72qqJ2QK4iyAc902F0wI1w7QDKcrkoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mzl5Yfqd;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A2D606A31D
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 18:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A2D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mzl5Yfqd
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso20711395e9.0
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 10:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098798; x=1797703598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i2eBa82A7LrAvNsFeBQSeFGRFRLF9ivKrSwzJBQ/9R0=;
        b=Mzl5YfqdOvWDBL2ltdWcp7sCM5bVjY2zOU44r1YG3u5PVoVLI6iXuZOa6vJxHpYk81
         +x+HYZdwSA5CcFd6YOYi+xoCPDh9JkQSDgU3mVDb6RpNq1oNgBV+UMMf7fKFxaGxR7Qi
         hSMk4H2mT17NaMZcD8o3QqgiOe5/E/AbpSI3C0qrRvS7SO5xwLqK7LCd2Pi+rigbjqf7
         0szxY/JSwA4chll3gB916J91BIr09A51hNFRsq6JpEkeg73PPZQLLd+/d/xC5x/lSEtA
         TnR1PJLWh7pjQiFQ4lhcgIfj80iOsH7XOsBgHXZ2HhxIegPPW9Pe9LDJC5kYLxVBnxtJ
         81TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098798; x=1797703598;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2eBa82A7LrAvNsFeBQSeFGRFRLF9ivKrSwzJBQ/9R0=;
        b=08a0pwzYkZck8VDc3ma90B0IpAiHSB6372mcoFxXQjEGj/xw1oOyIpsl1L4rN1zjSL
         pTQDCLG5eNkcL1U1s5X2X5Ga36V2OMv4eyUp97SdnskrPd3HuPCHA6ccC4Rle0sPjy9c
         m6+cbckNjSmUm+cX2mUn2MaXM6WEl2d5eU74moi3nN2rmyi9RLvh/MAxXSVOZKxYIj56
         vl5VUO4ZApNWtC1aCngYT4z0FcxstEkHuMdZAD/w5EvCRcZREpAf6/6t3Whkr67wCzD4
         /MbyooEWVHjhvt+H4SAKMRmPzUxdZEXhz4ymA/va1LjHFIXIz2eDRapapCzaxfU26uQf
         S4hw==
X-Forwarded-Encrypted: i=1; AL+hErF6t35lPPslQReYpGOqQXUdWL/6Li8Xbhd+w0rJTMtnGQlhYn1wnWkYl1wwqwXW7OEBFjO9PmhwHm2+fhvfl0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RfCwzSIg5oMva5bwZwnvNOPLjg+X7RSJKqnQ4h7VRjyenBi0g
	U0DPeGFs29fjhU1B1tj3JeahcsX+KuASqkmVtLAib5tVSik/YKrNxKFa
X-Gm-Gg: AZFdTZckLXisoPZgwDirg+Orn+hPU2sXPvyQtKQPDgIM/OtUT38EcrXShgDxYfd45s1
	rbMBDzWTaP6Jr0bc8LWb9D4wUgRvQ1n8UqvGdQKnpIJ8CaCgMQly01+fExHr6yiOnSK2ecGXnLc
	qPydBNoroqxR+469N6XH7f8igluigtrblCinnYnxPA4kyCDRMpCr7JxmInvuI0reEjh2w3hy5vb
	2VHs99lGKc7CbtLd8wpJ42EnQicNTyzeDsO5fOUs6swgxjycw3/i224GCXoskUKp8SnbyEQ2ojO
	mcS9hiHluHEeYbACmc8YhIFzFqTGPzr/pwJlLrS0o+APAtCdlFn6RkrPYR8Xib8xjg148nr6THe
	HVk+8bUpkPEb8oM8Ydh0oCQVkcN/ee0SgykS5bMUh4XFYMV8QjR59bOONbWGvoE+iFheofkFYpu
	dLH/Sii9yOTmE61SHZIDPZlHknCche4sZXErKUfEc8PRV8iisGOoYKy/eM8yjWJSKPbEjrri+LG
	jd5mZ+SAbLZtgdiNVnasVjXUV6fRny9NhiPLRMDGSaZ22RUi8usGQHFU6j5sXlLNrOix2hM4vHE
	tm+U+m08BMleU/iZVZbxquY9X1KwMcEmphgKqzv3Hiamx8P5mnJLvwclRiALVJv6aA==
X-Received: by 2002:a05:600c:1d29:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bc3686d34emr38805095e9.6.1797098797558;
        Sat, 12 Dec 2026 10:06:37 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm15225474f8f.51.2026.12.12.10.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:06:37 -0800 (PST)
Date: Sat, 12 Dec 2026 18:06:36 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Oleg Nesterov <oleg@redhat.com>
Cc: David Carlier <devnexen@gmail.com>, Christian Brauner
 <brauner@kernel.org>, Shuah Khan <shuah@kernel.org>, Josh Triplett
 <josh@joshtriplett.org>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] pidfd: add PIDFD_GETFD_NO_SELF to pidfd_getfd()
Message-ID: <20261212180636.3074997d@pumpkin>
In-Reply-To: <ax1lx9ZxCvE1bRCo@redhat.com>
References: <20261129212732.805592-1-devnexen@gmail.com>
	<20261129212732.805592-2-devnexen@gmail.com>
	<ax1lx9ZxCvE1bRCo@redhat.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 16:18:31 +0100
Oleg Nesterov <oleg@redhat.com> wrote:

> On 11/29, David Carlier wrote:
> >
> > +static bool pidfd_shares_files(struct task_struct *task)
> > +{
> > +	bool same;
> > +
> > +	task_lock(task);
> > +	same = task->files == current->files;
> > +	task_unlock(task);
> > +	return same;
> > +}  
> 
> Do we really need task_lock() ? I guess
> 
> 	return data_race(task->files) == current->files;
> 
> can work just fine.

Someone (or some bot) might decide you need READ_ONCE() (twice) to
stop the compiler tearing the reads - which it never does.

David

> 
> Oleg.
> 
> 

