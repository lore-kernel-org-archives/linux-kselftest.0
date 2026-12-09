Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840167;
	b=TdIZOftHuGLQM7G5mTr3DZRCX6vstWisceBCGYeiy53/PVfTsvb+12TMgfzynsz2Qo/2
	 6KtqeC23zvmBfLmAmpRXJ4TzZCv/e7rRteZqryD2b286JVpvHsGnDPXjtVwEnaRuant20
	 eJVnO1fWnuZGDlxje0zHVhB+i8/hTNPoiRjnuvjTgL4/hGYSnXamn5Vagfx1Rsl6nFQEh
	 VJRMnue9jErTFM9RoTWFTfWvujDo6LNY393IZ+4Np7IH8JlAu7tyPRj1qS3rrgBwdw5BQ
	 UamcV7dENeZsGu6chEgmhysSCnIxvyyPP8JTPCIBwxcrc1YhhCaUO0Dic0K4DLXAkqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pgDUpGqTj27SjvFof4fWZcqrX32nHlvuzvbGy4KuhuE=;
	b=vMsxsXjm/PSSTD74g7BPy4y7kpxPjb97XG5Bw3cLjtg2RC+CXw8B/P7mU5XPOCMfdaT9
	 hfGwaWkeTFXjsFGTYtprQ84l+kw5gqBwanXEnDl0RaScmkStb/6AG5U9nluKcOueGiFQs
	 /04REgazJzBAgWE7M5T6vVplj9JCra6/Q28Pm5+q5fGhuwwxD9wTuv3eRU7YEOkv4wZUz
	 NeGdG/nZ0hXYTMdKZy5Ms09GzahV2nzqo68fSrn9JmJ/QR/qTgndK4JBmH5C+jgu6F5KE
	 2abU0smNyzst2ToQcxRtmJTstNdM51LdjHEt/jhCdRyxW8J59hhaWAIkgc0ihMTQy5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TscKTeTb;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675A5606A325
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 18:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 675A5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TscKTeTb
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f05bc71e01so7485485ad.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 10:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796840167; x=1797444967; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pgDUpGqTj27SjvFof4fWZcqrX32nHlvuzvbGy4KuhuE=;
        b=TscKTeTbtezaJ0wnVJD5MuufinItLyjtLAfuOMUSob9l05tuqkWlDHt8DgAZjyPiFn
         6CE73BWmxvtegtmKopACUcftUFMH0MOYuIfl87wRqJE9Pnq7eZqUz3YazwozK7PLFlXN
         IK5UiitevZcszLet14CFvjP7Ohb2SgPUd9RzUVZyKyHJ66Oxcoo050OVwPOpSeQAmFwK
         yYSyLxdOrmPDkZ5Dpj2H9dgi+vmyYJqX0QD4qLf2whI+ZoByLhokaB7hhlArv6DhNPin
         tK2RRSHNvJA1bwJnJeV8hpKMEk7iaz84nKJrNyCiXvG+6ihk63RMR4eCGsT3tWJb2P1S
         +7AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840167; x=1797444967;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pgDUpGqTj27SjvFof4fWZcqrX32nHlvuzvbGy4KuhuE=;
        b=yR4Eu1WB8LtwbhcLsTBtrPX46i59a6n7GBKacw55oPEey6JYhKIcjXep+fr5NCtaj2
         hvFWwfeRK9DtXdy9LUG1R6YSBfAOQeTOK9Yqk0e7JdOtAxtdVHdBs5G0mDZ8RPsnNEZk
         ucxVfZsDMhwGtMfZ6EcYLwJw1NyMNs4p9uuPVDrQDXUmkPxHLwzSpa1S/IbD/5tx56Br
         OGgiG6ljaEA7f8rzycFsd5UkNc1/TfCAmYDzdffcMC9UUCbrHwJzK/deBZlmDXJHO0W5
         Q/7nJhZlt1P5Ai37zUWWELLKNXgFF/ZDBDt8T+QLNlxGLoSBwBz2bKCyFFSIiWOWVhTR
         +Pqw==
X-Forwarded-Encrypted: i=1; AL+hErH8UWzr5wzIUHGHvT8KsxX66PlHubVrgtdhZWE8WDCo1rSj65KxfnXYZebgvgfmTsQ7Hu+xAXG4P87yz0EXQ7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+ntXU4loN0PbMdOXTXMCYDWe8ZkemjTy2mvIYqVHBtqbN3e05
	HSotd0/9muFayYLYOpGeaQ7xtF7c+h3MjQroQm8ZALnJHj5bGYlXOo/cOehpBnbZ+H4=
X-Gm-Gg: AZFdTZeFnElDhd2D321h3fWriSIb+mk9CLXrioaY+teC6dRvxALDgv9EA1B34amEa5W
	JtX2cVz6VCm9Zh1w77z5S8OJtF6rz3b7xh9Xr8xDSap2a3UeThukZYk0jGSmRYCs3bdY0RNVyDm
	9o9f4JwwXOgMol8Gd4MzsGje/YVFDTj0vrmZMIc7oculC6DpTUUXk9x+b+carwVKCnpFVCb7k0k
	w9KtB75AvVICiuBZPY2WtPVnrvAeDw3Tls/8yCkJhQc3eUTeKfE8pcuAx68BbFQaSM3Ymg0jK4Q
	70bDTSB9IOKuilB8mzsaXaqjEaF0u4LcTDU/JbhmvgrSlGh6WYpnbcLmSU3WjErP3CLMilxs5DQ
	/urNER775USUmPWvjVwSWsIQTWv5e2+hNm3eeriTzXSAPEbWvzUvVSbkfo+x1Ih0VRh8aq5eGm5
	cTiKmCZOmRyO8ItLOaHe/96il4M2yrgiD21K975e4+RGPAV2EqR9kum7OyV9HSakTG5smNwlf6+
	9UStvdR4hPs9tC/Vi2yKEXhua9nJv0nrJj3ja5+kaNC8z7Vs6xzA7blvgy3fD2+q2Ml1KZW0iN4
	qV0CerrDrA2YgyV6drYc9pOMHMyM/b+2T8fIYLrTBByC/DkJwOM/FfIYH7c=
X-Received: by 2002:a17:902:e745:b0:2ed:3db6:2eb0 with SMTP id d9443c01a7336-2f42c599921mr37327075ad.48.1796840166697;
        Wed, 09 Dec 2026 10:16:06 -0800 (PST)
Received: from localhost ([2a03:2880:2ff::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c555bsm22042745ad.28.2026.12.09.10.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:16:06 -0800 (PST)
Date: Wed, 9 Dec 2026 10:16:04 -0800
From: Joe Damato <joe@dama.to>
To: Mohsin Bashir <mohsin.bashr@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 1/2] selftests: drv-net: netpoll_basic: report
 the number of polls
Message-ID: <axma5HmK23XQMhqB@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Mohsin Bashir <mohsin.bashr@gmail.com>, netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	linux-kselftest@vger.kernel.org
References: <20261208192840.2808568-1-joe@dama.to>
 <20261208192840.2808568-2-joe@dama.to>
 <8aacf729-15a5-4fca-9e53-e04ff6d178db@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <8aacf729-15a5-4fca-9e53-e04ff6d178db@gmail.com>

On Wed, Dec 09, 2026 at 07:27:18AM -0800, Mohsin Bashir wrote:
> 
> 
> On 12/8/26 11:28 AM, Joe Damato wrote:
> > Print how many times netpoll_poll_dev() was called, to show how much
> > the test exercised the driver's netpoll path.
> > 
> 
> So just to clarify, this would be the count across the entire system, not
> just the DUT, right?

Yup, just like the original test did.
