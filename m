Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429422;
	b=OKCcXdze92gO9pKMjezDbUbTxf67T7QuH0/dWGtdIkt94+tdpHwvCDkW911yZWNnTYgj
	 RI6LJhrx+o57xqEZ85Gz5P2+B6XEmknD+l8UTjVl8+CkPjKqleTKvu0nAMPbb7lglVBSf
	 X3/lgIxmsfhKI0H7xMcdap23+vI+El1PuTjkTnNAmK9xOJKVMPTuOd8QM4ZUR/HbaUsog
	 kFHGXNwrcHaSiimPJQAFhDNDagmGf4xO22NkWOp1GYzIdBigL/ErLPglj+12BO1T5Npq2
	 Aj097P3eEf7gKSzG3vpu06BtdJm2zYkGUnGN8K4TtLEGcnLHwoImkTCOSoreUqXpfVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429422;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
	b=1AJvZq0m2UvrphgYimZ3dE4acVOZe2eBrq3Ch1n/Ix3dR2OwEXc5/SiomB9tfr8Ekugo
	 c2D+VSmUujlwJ1L5YwF/RYeb1JtqNCAs9Z7HuLBJWdFrrOYZlvzi1oxXSsfYGCtscR5oU
	 IxEESBLYCtm15LCZtEopcTHDSNe88RzSiX1i9eMwBbAnRYLo7T7ff+uJYYBZbpDAg4G7b
	 P2m7Lv0NJdxUtFi1gk54VG31TdeQ/hJagP6ZBtQiB6fdUZYrf9tvgxCGEhL68nUyH1czR
	 VsXCmYu1qgcMuOIcq3UXx/LgWCBU6YCjSR0zXs+NVP851c8eq7Afi3Y/MwsD3+GTUNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tg8UvC1F;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=amCl0UDS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522D5606A334
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 13:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 522D5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tg8UvC1F;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=amCl0UDS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797429420;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
	b=Tg8UvC1F0TvpWrWTb3Pn/vYazZkOgiVVCSsU6JbTGoVRdQcm+eK09ef2kUzoytLohq3kCW
	4SkLIBm9OI5+sB/BKcD4JxFLO0nWD7BGgZ9oyiIyHj7KNJM5BBDukCacQ9MpSRP+65pVeD
	uFnZrTVW0f7jsTirh6k1G/GMWulK5/M=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-333-cOhkjUpoP3ye0cSDmmxceQ-1; Wed, 16 Dec 2026 13:56:58 +0000
X-MC-Unique: cOhkjUpoP3ye0cSDmmxceQ-1
X-Mimecast-MFC-AGG-ID: cOhkjUpoP3ye0cSDmmxceQ_1797429417
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e4e1376c6fso1330432f8f.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 05:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797429417; x=1798034217; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
        b=amCl0UDSQ4dVJisaFX2YG1EmTEeQyW0YDJcExKGuyybclucGJa6Yd49EejJWr/6O1c
         bRGh6oy0Dvg6kXtl2w+Ts+jYDdk3H1gIwg5Ffz4sIOyP988KJVsJWVJyVRG8cFM7BQ1X
         bYPpmcyrmf7NVzx5b60VdBNNSZOafq4Jdyh5y5Lq6kxXmzoheNBCkOBC1l8k/LRQEukM
         gKHFMIRQ3qBheCi0o5xH13GqUsQwCMK9Kj8yM7pLRReFRjsdsoIUY4u7NrXZyDgZMHqp
         sti/B2c+r+81wqSJZf3GixvPwr0AeRbASdWgkLEqljuRydrg2N5pFgR0MoNRP3KvEtwd
         m5Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429417; x=1798034217;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
        b=yw1+P20+/32TnoEqaJbHo5nP2JdpmnAZr1fIrbiRRLjMQqcITQpM6dQ4owrKvGeF7p
         wylPnO4H+EziJV0XTlW2Gxgma5jKKltWIbyFlYdQqKn+qeDW2Njg7gCoPMHDo4wYLy5M
         pnGWMrv6XaNBzEr+22QxGzw7aK4Gd0m7tyJOhtKa3ee5ic0swZRLVmoEOOKFs9DQi0du
         HhSvni2x8QayBQZz8T/VUH4DK9+8yw3kws25zGHPcCmkn2hdAQ+iylFusMpwn+XR45r6
         AUEkOmWC6mONPlQPkJ4q7Yd6b7E13Q7uAgtewpO6cM3eRZyZSLQCnE+jPUWuYh/C2GeJ
         5whw==
X-Forwarded-Encrypted: i=1; AL+hErExAT6QqvPX0Vsw6ZR8UuLxKW618f8kirdLFdFdDcS5pAObuGfg3SaKcz2/b+Mctk/U95/O38Kkudj6NK6QNiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs0b+ekx9GuwtkZ+G9IGcAOaYdiYA9WyeEvCRItqweBQrDlTqm
	K9tevhbIcWl4KejlFrIYn1DnQjRlyTlFTrv8aWGVWVtpWciaPTunpz87HxYPlPJp/whEOWtse0z
	guUTF+hB5TbjS7D1GGXvlUj/H+csZO1+CpnqttXgHo14TfDefEnOryse4EniqtGySgmzKQA==
X-Gm-Gg: AZFdTZcO1r7wBZ4mOEjIu8R3hUR4w3TLckzpj/CcDa8QeWp5tsgh7F8yQBYp1y6eXtp
	9RKGgW1WunU/3UVCFZQhebSgSgqha3CzwjjEY08gILxG7QG08pGRqCXMfS95iXZLpQGgkn6DGRZ
	ReqjCMyYy+KJm1iQcBr3ARsRU8HX/+GatIYXWEhDK3JkkbFK7ZiCooT6DQxs3oIfREgzXkr+FP3
	hgyztjSKfWluCEV/F+rUz3PFu8hsEmqcB9U5J2L8ClcKjvXyaR7C1tYmPbJdkqp6TPssaaLVUWZ
	eAoEvrmiUkU6kETok4Qkn9MTrXhCZ3oOVnEgDHr2WmwiywrHbSCZJ5bKXM3ksHmDWZ6ZpaLwXNN
	6hBQw4ENSeuwWUv3WTh2xuSDAbkC23vilO7kH8B0GjwFFHHendbpHmqJhFLbQQbW1+XgbtEpBo1
	ibtcsmh7asTW0sXQ==
X-Received: by 2002:a5d:5f90:0:b0:4c9:845e:7722 with SMTP id ffacd0b85a97d-4ea596e8d83mr5254872f8f.3.1797429416910;
        Wed, 16 Dec 2026 05:56:56 -0800 (PST)
X-Received: by 2002:a5d:5f90:0:b0:4c9:845e:7722 with SMTP id ffacd0b85a97d-4ea596e8d83mr5254840f8f.3.1797429416558;
        Wed, 16 Dec 2026 05:56:56 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm5628899f8f.48.2026.12.16.05.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:56:55 -0800 (PST)
Date: Wed, 16 Dec 2026 14:56:53 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 02/58] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
Message-ID: <ayKYpSuAYeAFbvHf@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFRhPKS_LTS0dRm@jlelli-thinkpadt14gen4.remote.csb>
 <98dc3d7f-9dd3-4c31-8ce3-a83a971f833e@efficios.com>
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
In-Reply-To: <98dc3d7f-9dd3-4c31-8ce3-a83a971f833e@efficios.com>

On 16/12/26 08:48, Mathieu Desnoyers wrote:
> Hi Juri,
> 
> > Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
> 
> Thanks! Besides your comment above dl_set_donor(), the message of this
> patch will change in two places in v17. Could you tell me if your tag
> still holds?

Tag holds.

Thanks!
Juri
