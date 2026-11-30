Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060955;
	b=QtlToKsMN3I6bk3Im/hs47te7POWUMWA4LseBCYgTacC0x0zMBEx0/9XQfj0uT/CbF3l
	 Eyb1/zIq3ABBlvO6hHm8E/jf6FaAevLKPQqnGzpZm9BnneyxmkXZVvTMvRR0ouLIVdSQU
	 ymK6zJ0/FVy9v+6v259nVCpYB39VTJQLy8yycv1ofmH0K/sOpKKvVyALP1+wQR6uI1+ds
	 rMHCAi3KIqrlpTMKySrGeYiC+GOdZqyZEjj0PkQmGmY1vOczBUKC6iVdEbz/kKosWflth
	 oW2tt7QiB8i62jAEJ5+LGPV6QwFmRfepUW3DGBI5f72jgK5S9NS5W2Gdj2tjTCHFUwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060955;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BEoR/6Y6OeFkXN5ZTVIhs2KF72da5fI0qduF8eZU5eM=;
	b=dQL6pnyyY2iEzvYn8TGc20WjYZLK2s40JiJgU/2yypY1UVUcSo26NvhxSGKKlrCo5Mu4
	 VWuTHEFgf+k0vnIgpDNuhhRmgEDZCRRociAUXzobOY2Z1VWwiaPWREsiDWfoLmNiaHUEJ
	 zyigNkA+apIlta91hQzBRDQHFqU+n89JCo+cXcnnBQnAtDJALtkbE87DfRSMa0NgY/2GG
	 k9+/dXNIAn9c2XmsVWaBF6dqEiYLsA2fx7Dmwr478C7l9ofUO4MNjHrxIsKFhBnNIGWs6
	 FKrNqYv2FGB7xnp4yuSKG7IfIg0pau7CmoUSViBJEOUwY0Xzr/8kAOMfopXAJS4YHlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Qja2eJx/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SD1atOW3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DEB606A32E
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 17:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20DEB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qja2eJx/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SD1atOW3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796060954;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BEoR/6Y6OeFkXN5ZTVIhs2KF72da5fI0qduF8eZU5eM=;
	b=Qja2eJx/mSO3XN/G0+F/Cije31O3ZyqvY7FomCkiTB59yCKMgdpOE8QeIRqYLrxoK+/h2W
	R1MOfl/BqWw2qOoafLbjovsPTTkHFsqxGDDMWB0byOtLwwS9CwKDF1zmyZ9a/Gr9Wy/+IG
	hFyCwgeyQOTPxQkCYI6jJMoC7KAzF5g=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-456-FhMrx8wFN0y3lGELwyl5QA-1; Mon, 30 Nov 2026 17:49:10 +0000
X-MC-Unique: FhMrx8wFN0y3lGELwyl5QA-1
X-Mimecast-MFC-AGG-ID: FhMrx8wFN0y3lGELwyl5QA_1796060949
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so4293669f8f.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 09:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796060949; x=1796665749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEoR/6Y6OeFkXN5ZTVIhs2KF72da5fI0qduF8eZU5eM=;
        b=SD1atOW3o0lA4npLOxwjmSbwnPiugf4awOhtIIF/al0vFWMeVmFH+yCAfSg/DGMwQW
         L7k18FsIKvZx+P6pND86jr8C6CGAT6BkMSrMp+85UJan98cZg9mXaq9GafkNGtZjbOhE
         HwE2NsmX4MzgjfRmadG/+QVB44rqZPEUuhsh0v9fdAW3s45ECV7dsCaptElqqCDzlcvT
         +e+0jyRpIVqPR3rlmOZ4guyUriBETBw7zNzRy01G9e3DoLvf9svpPNyb+GMvsIRQEqjv
         jJ6QBwC0RgxNtFIVoBX1huYZxPRJisSLlgAs2xmNcRej6F8GHr56LslXKcyEQpU1itHn
         WOCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060949; x=1796665749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEoR/6Y6OeFkXN5ZTVIhs2KF72da5fI0qduF8eZU5eM=;
        b=rNhuxsdZ1i05LNZAAtnygB5/o82fgHMVnmx8X7ZWvDpYOvCOYo6Zzam8Tk4qlEnY8u
         OjE/UffwNP1B9bwonns7v/w/MiaJ8fXUvgboyYyMSZIl9SZzgfc5jV7vGiVZa512MmPy
         DsuKBLNDu++UQmCWFBHhJC0rTEo19/erJCTepivTMRwXYNx9ZxxuBb5yj74QcgJoPmYB
         OgtHqfHoKfk2OWRhSqFidnkcr+PP66ANIH9wa/QIEXPsxKNzkXVKu+YMRD+8lO8uh83L
         O7tQhG3eyaMn/MtCAxxzxPY4M5pOCB6aoT8qloZ7TK3oYgnQkPnPZioGyjHueUUO7i1x
         pqXg==
X-Gm-Message-State: APuU4Z9vUhx+1A6XTVO1l87WEPBFqArHC9TdTZdCuX5ANWa0uN3zZgWI
	zimDaGRoJJN6j+2/94LEomgpx9Ktmu63cYjoMKOfEGr/rOPyLd8q6DHcXmAg++VPRmRzlKvEV6Q
	s/tORhwbOMtcszUMZuqB3EC2UWCxH4APhN+NMMC2qiamRKiFi4yKYRLrjW/JoAo1sWg7MLA==
X-Gm-Gg: AZFdTZeIMKaEc/EDMBz6Mvli81slbbkdT0r8kXTO7yjEqehIUR1YVAAYi95VYzoB259
	L7a01/KLTNmyiwGkMQijyAQRcQ78Z3M9CS0aX4TFNL3SrJamiewoAwYa+E4hBtBg2QUwt/a8vWX
	ZFhWZJMK0FY1E1fNfNAhD9rOGDw3fQu9gfUxOAKEW7UyD+zpVOybTZRt4i54BT7RpJc+AgD/C5C
	A+s8xrUhSxoTkus/UgcMLn8wNTQHwgWeKWEAthFfM1/OtQ7ZDG2bA1fBk9pol6W+Bgt9VDRHOXq
	rROgNGFXhwMuAMfiBDZF4cNr0gKusv/cmixXtd6dSxLh+tUeT3QFhVMa9nFCnrbLomfriePuOa5
	V0X03pCR/JkZ2vHFlZfMuo8GeUlwJC1Pdbq1T1PVj7tsSOgrDxSBHHSRLeR0cwG7a/CyGOpLYJ/
	xe7/PA+6gY/thF34Bp21nNyXZ/jmAug514O7NxkTeD1C7Z
X-Received: by 2002:a5d:5846:0:b0:4b5:fdc3:33ca with SMTP id ffacd0b85a97d-4b5fdc33455mr46386388f8f.32.1796060948895;
        Mon, 30 Nov 2026 09:49:08 -0800 (PST)
X-Received: by 2002:a5d:5846:0:b0:4b5:fdc3:33ca with SMTP id ffacd0b85a97d-4b5fdc33455mr46386342f8f.32.1796060948290;
        Mon, 30 Nov 2026 09:49:08 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm75679732f8f.24.2026.11.30.09.49.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:49:07 -0800 (PST)
Message-ID: <2fed80ad-9a3c-412f-ac4d-45ec8892133e@redhat.com>
Date: Mon, 30 Nov 2026 18:49:06 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] selftests: net: match the local port in
 wait_port_listen
To: Jingjing Xu <xujingjing@cmss.chinamobile.com>, netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org, kuba@kernel.org, edumazet@kernel.org,
 horms@kernel.org, shuah@kernel.org, willemb@google.com
References: <20261122154923.1272551-1-xujingjing@cmss.chinamobile.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261122154923.1272551-1-xujingjing@cmss.chinamobile.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/22/26 16:49, Jingjing Xu wrote:
> wait_port_listen() searches anywhere in each /proc/net/{tcp,udp}* row.
> For UDP, a connected client whose remote port matches the requested port
> therefore makes the helper return even if no local receiver is bound.
> Callers waiting for a UDP server can consequently continue too early.
> 
> Anchor the pattern to the start of the row and consume the slot and local
> address before matching the port. Consume the remote address before the
> TCP state, and terminate the LISTEN state match at a word boundary.
> Keep accepting locally bound connected UDP sockets.
> 
> For example, in an isolated network namespace with loopback up, run this
> from tools/testing/selftests/net, with port 12345 unused locally:
> 
>    import socket
>    from lib.py import wait_port_listen
>    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
>    s.connect(("127.0.0.1", 12345))
>    wait_port_listen(12345, proto="udp", deadline=0.1)
> 
> The original helper returns; the fixed helper times out as expected.
> AI-assisted review found this issue. Real IPv4/IPv6 socket tests covered
> absent, remote-only, bound and connected UDP ports, and absent, bound,
> established and listening TCP sockets: the original failed two of 16
> cases, and the fixed helper passed all 16. No hardware tests were run.
> 
> No kernel instrumentation or fault injection was used.
> 
> Fixes: 31611cea8f0f ("selftests: drv-net: add a TCP ping test case (and useful helpers)")
> Signed-off-by: Jingjing Xu <xujingjing@cmss.chinamobile.com>
Can the unmodified self-tests really hit this condition? If so, repost
updating the changelog accordingly. Otherwise do not resubmit.

/P
