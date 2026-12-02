Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236362;
	b=eqp73Z/E1G2nKeE+0mFTerbOF0NjfS8T69nkHmJKrN8GFxdpau2HXqx8c7lU9UIU/ey9
	 dZELJFtU3jtGq+SC+n9QV03aPnXywtWds7fvC5jFf1oaMuQkSeuYWmtpIEA5DTWhzap6+
	 roEsqu/w5TyMp5UMcVohYBbRpxSnGqbupZFAhPCBLA++IcnN/TInJF1hEDqAO3jF53WBl
	 9LWVnv53WiRC2fLEAITV7Cv0MBD1lvan89JBgW3l7kOijKRf+xKqSyAl0Iwk3XwJ/kcI6
	 6Ue4fPqIiMcnYTAQBmWQUWd60nwKLot1Gxjml1agq+iLOEDhYTGTtcrgdrki14aPSYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=3m6THyJRLcUa/j449nps/Q2LwKGCqjXdkT27RyugEAs=;
	b=ZPLg6Bw0dcZTw1mYe/yCWLHoZ81Vd4E5lno2hb6V2T2nkDPO/lEBBOV7TfcVmfnWMWD1
	 aGW5q83IQGUnbqyYQ/8dNEbOvpD8as2aaFDOiyMAlCt9JbShPECs32w0iVRIYZaSL0Dgk
	 E4yKEEHZ05SH5DD2s7r6PQK1mlPosR0b+BgPAs7BpHbTtJQmyp1v0bPgv08ELTUpvys9N
	 mkM6o4vaEtVMFjsYMBDafZY/kTjx0Et9Lm/ewAiDBmCxEYnlFSvxXzK1UlgnE6XoR2dQC
	 2pY5uSU7KTxdTil8vHl8E9gaBT7ctRuOFQAVJiopSXPK5bllVCDE5sCXcF59X8IvtTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEl19HjL;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F772606A68A
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 18:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F772606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEl19HjL
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso2080329eec.0
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 10:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796236361; x=1796841161; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3m6THyJRLcUa/j449nps/Q2LwKGCqjXdkT27RyugEAs=;
        b=uEl19HjLJiJl1CZTGesnZyC47dImcyR7bqXrFNzZx6fS1vcvsWe3BktXjw6yamwVn3
         nOmTzDQRsrQzCWkArWs7ZO5u1fgjK7CtcASWQiyhqAbsf1ubY8dl19NORt/OGWjALDfW
         Urfrew8zJXr5nylmgwFMDEqRsn7pgmiGy9W4K6d+zrBauxM+xli7pRjlXZIQHMkeLDwL
         bhZPkvpTu0Ho2tjnvxxnQXWUe/IVMP3wwiuII46nEr2hSdfQhsiYacWUrNL5rFn4np3Z
         nZ5oplm2eJ0Yv8df813zBWgKHpQBJO8BC2pirH51HunYnb9ZGZvyRUwr8iiWi6aGFlYN
         KnYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236361; x=1796841161;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3m6THyJRLcUa/j449nps/Q2LwKGCqjXdkT27RyugEAs=;
        b=bniAfrI3BJRD23q0Wvwd13ncLopikjhT3Zu5cxQXyrbElvkKTk/rW0rFFHe6+59WKZ
         CZm9qezMYfvVch+CQfDxu2sYi3Old7YMFxsjzD3OO3h3x8o6NwQ8tcvT7M6bambUwhl3
         kyOeP0aCvEWCXuHheLFdI2YOPaXdeEpkSG9euEJzWLGlhOl1KVYvrtfZ8gA8BvA5W4el
         GLWcUWar6i4m6apgL7QvWwYTCjZTHsLSRc+on1QFnO7XgZQkOWhyFQA5quJ32dKHtKjQ
         bsUyzBio4uHKM4kR3q+Qz274Q2n3aSv0hrpe5KgeXHKYip6QcyD6gtWb4E1NQZCC6Z/6
         NksQ==
X-Forwarded-Encrypted: i=1; AL+hErFz9lKTK1ua0WqI5wqMHrLJYFcF4xQBCWM5N9uib1yTSI9C2mxAIQ3KWN7kkl2e6H+p6HiWAzt7sfvQFvebSnw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wPhYTlYw+BONRFQGNwHN5la7l72pF1UqnoxL7UMB1uvPZToBQ
	DjBnNMNCnzXTqJKYhXhhQ35M7pw+9iRgfdNAIA2GlE29kzi4nTiFi2ds
X-Gm-Gg: AZFdTZeUtLshD66NmubcmTwKL5RmMWXEYjS7KlabsnbeLANnzhWA8nEcmxh8BYvIOFS
	wIa2uSpMxh6N1r7AoqaUW/TtYnh3Vp5vVepIqNOMWJ230Byl7DvnePtGDmPv7BORzVJZXFI6ZJp
	weJknEJcGIj7AocPoYCAb/i+kExtPkEl+RXyxUwhbbYIQQlCKQAJkNW2Qwr48JdOoyQU6G0I33n
	0nnENHCGWAKtpQdwMZGHaXxFWjeJDLNy7UTpCldkAAR4N5Me1VnFKnuYjZyQK5+L3Kh4gJlxkxD
	l2rUXtKTxdncl7wvbb08P8Qo9rXQVVJf2v8axRG6H93e3YV0M6G5F9GBI8OQZ8dB35hVTwyWpm/
	dR6mLgtELEFDi6L8DkzIMhXrAnjAgZ7+NHTMbUn//X4AEmGS/N4O3ckEACGuYnfuMP31sj1sDbl
	5Ec2+uukOeNMwM/shiah3aG3bwn5+0/Oeh+1lVfuXqQVD1598GIj0SUQKauZkiYv64ZvIJ7oma/
	jskmEBsn9i879v/Pffr1Qmb7NEuLsEe0/YkeOOyqgWSLv0gDrR/LcTdvRJZkFKFTU8O7eyr3giA
	rpVfpm/1+vYk5wYcrO/t6A==
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr31143557eec.4.1796236361030;
        Wed, 02 Dec 2026 10:32:41 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6c::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm126643630eec.6.2026.12.02.10.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:32:40 -0800 (PST)
Date: Wed, 2 Dec 2026 10:32:37 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, edumazet@kernel.org, 
	shuah@kernel.org, sdf@fomichev.me, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v2 0/4] selftests: replace iperf with kperf and
 add RR
Message-ID: <axBjnrzbdiNAjumX@devvm16445.scu0.facebook.com>
References: <20261130174609.314114-1-sdf.kernel@gmail.com>
 <87bj75zanl.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87bj75zanl.fsf@all.your.base.are.belong.to.us>

On 12/01, Björn Töpel wrote:
> Stanislav Fomichev <sdf.kernel@gmail.com> writes:
> 
> > From: Stanislav Fomichev <sdf@fomichev.me>
> >
> > Recently added iperf throughput runs (918696-924166) have not been stable:
> >
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508305201279}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816851430006}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795621872379}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863365714747}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.38157195808748}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137239021106}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":101.73578035463773}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304223077422}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.79536587818043}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843017237692}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885187718259}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323033205535}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284599832805}
> 
> 
> Nice getting RR stats in! Curious; the kperf copy runs, are they as
> stable as the devmem runs now?
> 
> For the series:
> Reviewed-by: Björn Töpel <bjorn@kernel.org>

Thanks for the review! For the last 3 runs (936648 936169 935688),
the copy runs look more stable:

# # ktap-metric-json: {"goal":"higher","name":"throughput","value":83.663}
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":84.432}
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":83.966}

Zerocopy not so much:
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":66.633}
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":66.293}
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":78.66}

And zerocopy being slower than the copy is something that needs to
be fixed anyway. Zerocopy needs a kernel fix
(https://github.com/facebookexperimental/kperf/pull/46) and a host
setup (which I'm gonna follow up separately).
