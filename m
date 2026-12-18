Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595485;
	b=full4o1W60UkBX510bZarNvOuWxV+HdVgw1YlwaLEQG8IydCN940WrxByvPI4A+R9FLR
	 PIzzcs1Ud4jSn7qOMFWSfIDOirbFLDPzU+EDpYcCNgD/2Iiu1WVyJTkjxgwZldOmbD4Qq
	 lNU4MsPOjZdIrlHZni7owfTICRZNmaBnZtqdM99Pkk8Atb77seC+ePthoavlq/RxdEB3l
	 Xf2hJ3U48wKoW9qZYYZ3Z9rSicavKVf6It4UMtFSXvXgovwdqINArA41aVsu2dmyaSDFG
	 fHp4H+f/4WNx336n25Xx4K3Gf0mxarSgb4UsPLvQGakH5THkmDPlIZ3DwEpD6lMkqLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595485;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/UFAnslkDr4Vl8tx3YeE/hVhmrd/xFA0DWA4yjhAA6o=;
	b=ataA7PfTbCUjy6AP8h0mxzGVsa7K5rTt0922YU19Fk3KiYMCQgo7W2KRumC2o2a2hU1G
	 YMMnPKwCtT88sUOnAZHp1yj2Vxj8BJXh2eVC7nT4UYSbPsb2a5hv6OTPsYcHOMlB9W1nH
	 lEmZx3J4BAdlNwzB13gUfAXlKn/tTWxcdOzmORss80j74uIryA3blH4+YhSFF1g8dRiSS
	 9rXqJjFlMfCY6r5dDU2mQDM1jxF+7mSwDopbH/T85o1ZQYClhuVS4epwvfEuMy2hyjwAQ
	 3R0M8Q9MCc1oUcG5OvTTK4WNKKS/XOz4enRCNnmUkaB9Z1dc7VnvdfG6rHiplRBIBuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W9hQFAjn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F0eV6fFu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94BD606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 12:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D94BD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W9hQFAjn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F0eV6fFu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797595483;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/UFAnslkDr4Vl8tx3YeE/hVhmrd/xFA0DWA4yjhAA6o=;
	b=W9hQFAjnrXssNZZQPE7NDsztCGwb46PJEx71CJF8bA7DwdBrTIELjg3+r4EyAuFzHNdAgd
	0L6V6F8EbqYuBVFXgsEttRb7jPouz//IHNqg9tZQAargkWrRTy3YdHcNwWwAmkdxsiDPTp
	yLMZlyNpxbHMf51WljZjE7FueJBj3zY=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-394-CccWbHW6OVSvwxxTG3OHIg-1; Fri, 18 Dec 2026 12:04:42 +0000
X-MC-Unique: CccWbHW6OVSvwxxTG3OHIg-1
X-Mimecast-MFC-AGG-ID: CccWbHW6OVSvwxxTG3OHIg_1797595481
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5613042970so216304066b.0
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 04:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797595481; x=1798200281; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/UFAnslkDr4Vl8tx3YeE/hVhmrd/xFA0DWA4yjhAA6o=;
        b=F0eV6fFupgz0O4rhtzpAGh3fjM8/3FOUqLlh9O1G44PCL8YxQrYwwR4dzTDyj42Q6y
         +r1TxfxQAlcVS40ciL4KVLzvQBOiqO5+pB+hQQ3Jx1wCmHc3l0iHINbqg6LRibMH8BMz
         RKM1Wt0ggnH16jwpB0C1RNKzuEPp1WOUuhHSkICdFpGpyMQv3p6j8ZG9KpzUBtxaKeER
         1ek63yHHkrLMZ7cv2+tMDksMV/g5HJjsgDClAKEnkGFa7v3dVGIqT4630v5eDkPe/mvf
         rMK0IvPzBw0hqIchOgcSqHbjv0vMtY+BOyFmKu+0eBNNLvXp98x2ZwKpYfUQPf2S44ie
         jMHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595481; x=1798200281;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/UFAnslkDr4Vl8tx3YeE/hVhmrd/xFA0DWA4yjhAA6o=;
        b=z9LPAx9ok3KrGaATlAI1ru15BosI8uLoaq2xOHBuQ8+oaC7/09GgiwVZQHuiBJg9kN
         2KS3WOtfV6XdpOsQsF7UoQezYo0a1hPnwFT5yFhkgMkgrDzJJP8aHDDG+ti3GojcgbjP
         EeMdPiNxiYoEcBB77n4eLX1EK4mYbcoRnSbbogdZylibh8xUGa/il/KPVS0vag5sOPEn
         d8I3ljiok9Wkhwbn8cz3LkTygwNFfwPJTKhmvgaRgdjOGnHx1+ome1BPARij6IhsceQx
         r80wUiLdIL39KXe00r1DRFwLZteRJdqgErphPAPOuxPJfgENKFr+SoeTIYjGinxqa6hA
         klIA==
X-Forwarded-Encrypted: i=1; AL+hErE08TGkaIpiS9kyeoPOtLKgJIZuqXDR7qT7ZKhS6k4C7Htl83lpMTUqb+9BbB93uyJWxMqWD5gWD37HwOvHJuQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0CLAlLGMEruTnUsmfZvzVdKcnZhts5rrDbxvlhcGPjHsQU6iq
	0/J4V5FODIhv0zf9LQvAIVFVeEAF09rFBDy2OxEblJggR+y9WfaUyxMFmTuSPRL1s9n4VPJT2wg
	nYSxhaKGlAF9Ga7he9l/SVWf09Df84StTIuv9uqtuzWVCwjkzSegJMTsjN85Rc97xmuMfhw==
X-Gm-Gg: AZFdTZfqIQnmQh7Z0x8eEsZwJAVbO0PI5yZyVCaU6qBEItlgPsLFC2j0IsF1jiYjmeV
	tJl6ey6AvhJhhd57Nb/B1tOO1uOpJgaN9ypxtyM4tSeWdSKouX+zqyz3zM82t6XAW11v5fwXG+x
	+FrgWtPw6cMjGpGqYixMOzKPVqAHpVdijNJMyUJQ/+if/jHL1U4qmElRAWEDpJd39A36jQqJQSP
	Trc6kC6BiTk/U/vFlQM1gs3t814pxEzntfsdZJYlXpjDltX4bbm0T1NkLZXPMW1Yo4w9z5mppg+
	NB6LifYv+2C9JRvGsztm2vDVKL+zzSb5lLT2LjPgzCn0p5wcq+Jnexq8IPPuQhufrrJwxBXbGBz
	s7ggT+uSprOeoOFVTqpW26aJMIJb6y9XmKC+rZBou/78FfH7duHu2btZ+zRmQN1GpSFkT6ejS4h
	7sv3lBhxtHO3aOlA==
X-Received: by 2002:a17:907:60d3:b0:c56:8d59:bf65 with SMTP id a640c23a62f3a-c56bfcb0c5amr140722666b.42.1797595481038;
        Fri, 18 Dec 2026 04:04:41 -0800 (PST)
X-Received: by 2002:a17:907:60d3:b0:c56:8d59:bf65 with SMTP id a640c23a62f3a-c56bfcb0c5amr140718566b.42.1797595480613;
        Fri, 18 Dec 2026 04:04:40 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm10009073f8f.56.2026.12.18.04.04.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:04:40 -0800 (PST)
Date: Fri, 18 Dec 2026 13:04:37 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Yafang Shao <laoar.shao@gmail.com>,
	Dengjun Su <dengjun.su@mediatek.com>, Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/7] sched: Fix the sysrq-n resets and the rt/dl wait
 statistics
Message-ID: <ayUhVVYU3f9fbZHZ@jlelli-thinkpadt14gen4.remote.csb>
References: <20261210144311.615876-1-mathieu.desnoyers@efficios.com>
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
In-Reply-To: <20261210144311.615876-1-mathieu.desnoyers@efficios.com>

Hello,

On 10/12/26 09:43, Mathieu Desnoyers wrote:

...

> With schedstats enabled, /proc/<pid>/sched can show a real-time or
> deadline wait as long as the uptime. It also misses the sleeps of a
> deadline task. Four patches fix this:

Direction looks good to me. I replied on 4/7 about the migration case
Sashiko [1] found there. The proxy execution case it reports on 6/7 is
older than this series (sched_setscheduler() on a proxying owner
already hits it), so I'd fix it in its own patch before 6/7, as
Sashiko suggests.

On 7/7, reading total_bw from /sys/kernel/debug/sched/debug ties the
test to the debugfs output format, but it skips cleanly when that is
not available, so fine with me.

For patches 2, 3, 5 and 7:

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

My tag on patch 1 is the one from v16 11/58, as discussed there.

Thanks,
Juri

1 - https://sashiko.dev/#/patchset/20261210144311.615876-1-mathieu.desnoyers@efficios.com
