Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796831577;
	b=iblpYHiMtPCZy0yTLX6e5psXEM+WT87kQ2U8uMn7ps1/8FeE19qDeDqBWyVAMaUZokgz
	 6HUEmxLYc7uOrd0ToH9bVliMUYfQCvkxHEc2EqOkahYbmSny7YoBgz77ApLJ3ZbFi0hlu
	 +MMXLh/kAS96wrL9bWsEex5XYLitvn4nt5KvSgW0yp8NGin0EXoFIyhK/siU1tn9dlOZD
	 KI6hZPcr+sW/iuk25CvBpd1dIz2zaTd3lHLVYtD4pREo/5txYwKflLVmQG3l/Lihy9Jyk
	 hDGCTA2RYrg9p6uDfMLwbJ2MaEsakeS7mrTKYvsYJCNnCzuCaqiAj26XEjWfC0tC7pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
	b=IVkX6Sp+IAqEIvCGHhCaKBupPTo+hBhCF/b7vTHa78ycpdGAPEJOc8ocsdZ9S8cmVV6/
	 AOnOkQ83xjG5ZifjomLbkDPr7p0barUEkrIk1YdT6u9R9wJQJOxm9wznTgxnEJCe63SKb
	 /hI4q/FdqY7k8tv5qme0n1KPHUq0QWBPpdBqxbZz3MELMJR/drau34FfC66MqR+KLumq6
	 aW8kmEETqHm0eJjATt+Z4y2Rk3W+mzNYGYfKI67wKN/j8n6YGXWbPP58OaVk3fzgb0Vxb
	 TRxGe3bZi9IHMEyXWXT+FuwZhKdA/nzBeI3rk93aYDLmy+HXgw5eyN21RbALBjrgoYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexthop.ai;
	spf=pass smtp.mailfrom=nexthop.ai;
	dkim=pass header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gLzhjMd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D947606A680
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 15:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D947606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gLzhjMd3
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db89857abso1230167d50.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 07:52:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796831575; cv=none;
        d=google.com; s=arc-20260327;
        b=E3W1fRDM1fzpdiveH9MPIb026b6zFJLuB+TRd+dsgoYVc7qMyxXcuYNxmqGy9qaoDi
         aXQ+rXrqMD1qunyg++aE6ZVnjVEhSO+3X7o6AFDfd2RJ9hS1pjroHBP8h+Bfnu2gZahw
         98JYeAMvHVN2I3vpQ6CVVxXG95xvKoCQ6MzqAp+rbEPC5gqwZFzyvkgNMBEoYYIgto0X
         ryWlohaaXUZqcchgyRk3EDl9agopldsAbWwCUUJ/lMcSFlfLDdsf1zOzIMQuKSrqFhRz
         /guBLPReuQneDGHaikwavHMKSH47izwPx865ujVIEugOLJxMfczqVYW/ZAlqUQdnnL02
         sWDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
        fh=1dIrWmGl8SWnXOi2tWUkVZDwwNP9GH5SlwGejXIKSas=;
        b=l8kyxgCt81DLcx6acfoe4JZQKbtWUN1wlP4JGrAX3inHm8Cy89VC+TnJKd4R3Z/Rli
         3ezUEbf6gMtx1kVKMSV7NPxYCCCADRw1cvCWdAU75wr3F/IPtrHYh7Nx9qjCTr3t3oNX
         9Q73aU9zcCPIaRlUyes0J8HYmmYhwiEUeMH32DzpxeeTPsvPEbwicd8AO+ccr2n2lCvT
         jBKzdvz6YIB9YcnCb7OTIg1oU5vwWPafa6hz2S0ZIoN9s6UuRouR72tEcLp/jytluWfk
         6/KTeRL63K5vjgycJPACGnrPmIdevGApn9JJQHCqKqfLmEkC9oVj5FtbkY4hQOxr71b0
         ZT2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nexthop.ai; s=google; t=1796831575; x=1797436375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
        b=gLzhjMd3aGyRURG//8WCLjl12Ymw6aRqZrWpf7zTh3F9EOo8tPKyN2j/fWAq8v72zS
         BPdv2T7VHUrA5jpVroh31RsBSVntGvrxLrhigVGo61oD9zOLEvhWwyE47stOQ+Vx2Z+T
         Nvbc3iu1NHim5SHLWkHwxWg/MLvgaqLxECM3R7nz5ttJT298oCj9SWfIjXA+5ocFB4yr
         /CvwlR1s4R8RbI9X/+ga1ueO8g/3uoaBQd0dmtC6bPCZBX2hAixrWp1+0nHHcu4ioWix
         qyby1WhOcpbVuump3k2WTj6xdgziz8/n4HSjOkRPUu67cv6NGKH3t3KEu6gyJCWtr7mg
         w3iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831575; x=1797436375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
        b=TeabaxLbs3QCpLIxKoZP1vDO6OxseUFKB5veV+9l0WXVIbgT5wK5puo7aSTsbZb5eU
         BaQDjsSjzZnfpl9YgP3Np/0QrloGZHseZOC6vFrwGkIh3Pfcf/bGrhihy+ALEZOQC9BS
         3qFQiYHd0qhey4JzhUNZg5qU71RvF4/2Qd8LZvThaGclXcu5Nr+8rbPxyxyVAfphZjno
         77i+UmSDA04BnOTxQVmw0xY5pzBnC5SF++9zt919ouvbrIPb+3/s+1AfgL22hB0kwrvp
         Mco1FxTxKj7b3HVmTCPAw3aYVhGfTQhtIp8u6OilLVr9DF0R00fdKmLAA2jrsV2WcEpR
         iE1Q==
X-Forwarded-Encrypted: i=1; AL+hErFmKwcN0p/sk0CoNktXvDg3uHkmWJvN5etf9SClvHjLT82yHtStEirZYAAB81VQ6qZsHdgTYVbCbNRouMCOdpc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YOzjwIe2TtiOAMiq5VyC8xYR8cYqIhVYElVBRMHTjyZmUU7aS
	G7QtcYHenWFlgKvnE9Eyre+0vPhJqbbednf+VezZuX2bNOwEvf7i5kItnDljJbUD+/UVXke1e2W
	FH/oRSzztKs8Tf7mjvvbKSZ70bYM820gyP0zZdylWWg==
X-Gm-Gg: AZFdTZdQiez1rKOyh4a4jcX1CsBjCxeD5CP1TPAJEjGZQqxGpMgsUupgw6R9iki0Umz
	ckgGlKi654hVWvXO66Y6yWM2qk167lIk1DW8ELwTDPX0HEHtO5prGIYRguybUEAWyExhaOrpYDJ
	IWRFfsEHHw9+r3LYDHAvXSbHGR1icNNtrAU46vtETTo4PGinFEY8l1TwO1qrAZYd5IHCjyffQaK
	wv4aTjlrwYrdToUIaGueQ1bTdnvFaR3gysPrc0YU+yxKyQge3q/oMvT+n71JvVALY4r2X5PzQB/
	hG1ICVH+hU5aUoKH8jhXsu8U3JVP2gwztI3ZhVIX9Ih9i+9YLqvIbFR3OqNMdEMmufJK2P2yIOK
	owVL8k4tLlq44lTzmLQtkFbrihSENP6PASEkbo5vvzZtB0jvG9GNB1M/zvVYPCWktmRYy
X-Received: by 2002:a05:690e:12c8:b0:67d:ab75:a917 with SMTP id
 956f58d0204a3-6802dab32d8mr1048468d50.60.1796831575436; Wed, 09 Dec 2026
 07:52:55 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-tcp-l3mdev-exempt-ports-v4-0-b2d4465a937c@nexthop.ai>
 <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai> <axjS0mZGabl_AzvD@google.com>
In-Reply-To: <axjS0mZGabl_AzvD@google.com>
From: Kalash Nainwal <kalash@nexthop.ai>
Date: Wed, 9 Dec 2026 08:52:44 -0700
X-Gm-Features: Aa3M54pXRP3ME6-u0qkaoUag0FNZ6e-cG_VuHC2eYDR7L6IgyM-mf_If5JaGvEE
Message-ID: <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] tcp: prefer a device-bound listener over
 an unbound SO_REUSEPORT one
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Neal Cardwell <ncardwell@google.com>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 9:42=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google.com=
> wrote:
>
> On Fri, 04 Dec 2026 22:06:14 -0700, Kalash Nainwal wrote:
> > compute_score() scores a listener bound to a device higher than an
> > unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() return
> > the SO_REUSEPORT pick of the first socket that beats the current best
>
> This has been raised multiple times, and I have local
> patches to address this and related issues more cleanly,
> so let me post that.
>

Thanks Kuniyuki, I am fine with that. Could you please add me to your
patch threads so that I can locally test your patches in our local environm=
ent?

Regards,
-Kalash
