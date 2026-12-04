Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361743;
	b=H+pyiXYiElrsbwqWsKSlYFK5WUTDAZoLvOC8bbwdLE1UfI3hSgOywXNhh3U9EwOehWtP
	 snkokT6er7VFVFeOFdRIP17VAze7N1ExkL3tH7JxIPsAdWX7/RxXIBXAJITV49NydhiyR
	 QBOJ26ZyGt5VTmebUL0Zkeunk1BnVUF2CmYedQujj4X/uT5ZsLyxBzubotdWzWCFDXsKn
	 yPQZkinnjZSQWvZQPsAmCrXZXuF1usplrB/OtM9yHd3rpF1A+6WOJ5e2dDZp5Hp14P8xi
	 9QnWTW5B5TCsMS9URRnsxvujW6b9Li8Lspfj8RZGdc/iZyo9jAsB1bJ5sPprDzqV1TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0CO3Dl5sxcbiotHx5J6NO8fht7tRlrlo48L/GubLwgw=;
	b=GGj1THVmnXctsWsyuM/ezMzgtNi6ZMk/NQypjeX/LW/EEYGSytLiC5nqDYGU2BtCXSTT
	 oXfI7OUcH93nyIbMYCIV1bpOQ64d/O5x9SyaZBqh9AFy+3lPLIygRTS44wzAZSSBTRPms
	 zU7HDJjj6n6I7azs0UKIAtmKhcHe49eOvvsu5BubEff2h30StTOYXdmHu+wtMpeVSO2fz
	 tURw9k9mG468eiUkXbdRex/9YEa/Xn3qaVSsHvp+mM3aim+nrZ8ie80W1XjbeaSLlhlMa
	 AIv7Q3N+5TtBh7RvPBsevHB0vHJHmZx6M4BGjpm6rMg96edhvXM39ZdQZM2pJw02FTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYGwd3bo;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2692F606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 05:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2692F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYGwd3bo
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c71feeeaso672271eec.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 21:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796361742; x=1796966542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CO3Dl5sxcbiotHx5J6NO8fht7tRlrlo48L/GubLwgw=;
        b=eYGwd3boeEX1HJfWBr19M+AsrIpYnaj2GENKJP4a/iX6OK/PyZgP3J8p5KDwOWKDAH
         B0HV/Ju9g2O5tNTw4lz5e2ox7FOASn7y7OLbj1ZwLBssQiNiRVZwHriYLmJgAwKuNLTy
         c7FTQfKapmbiMv42XlPMIvrWASQMAIzgp4rcgq/IS11kdBnkxapITuy8gGXRq+UKIRQU
         2AoxRCtLWKW2tcoIsRKSI6DgqhWTPOfwIUGvvWj9kmZxdZ398BAUcvSnZN6km9w7au5K
         VC/1ccpRqkjVO4ojolWELCj+e9W7xXwoWMQvrs1crHuaw68mFEVzvMdYlwKDpGij2KTs
         F94w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796361742; x=1796966542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0CO3Dl5sxcbiotHx5J6NO8fht7tRlrlo48L/GubLwgw=;
        b=tmA+3eTZnvmYai+pYul5+Uc1r4SPHpWdSVg9gqSl4oA2HckB8IHPBoaeLVyTjXbYDI
         bzfh1b+sEnlarhOcnLw/llMOBeLPHy6Hd/oolquwkkNI2+gWU7pgx6HawrAmJe/rltHA
         KaTIz5QrJV1/Qv2LJC0NJrW4TzaaGVoJ5W+Xtpn6oL654wBlhbDBQHVFB4ewD6EUrzSj
         n0yYNM4cxwUivi244h1vcfzEXiRFv7Usq8k5VrUjziK8iipqzjNhp9ANWZKLJ/ECaTT3
         JeDFlJCdVppVlRSmxcCUyYTHAo2iTssrBgedlFAporRv5YiZKjHY1sX5uJLK0P9kq2SH
         RXNA==
X-Forwarded-Encrypted: i=1; AL+hErG1DBn1ZoobXS7kZENyiN9QA/nwrWcXuMw0iV7Cxds2JeX00q2F8tbVnV6afp8HgZ99VvtXOg1BrgoVx8j+qWQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4L0Sd15vfyyInO91vhjxf0x9RQMvs7+mp/fEn+7yWTaUdAZC2
	rpjQx12qMmHYsLhEoVdyX+n3bIEB2XES7YHLcNBMSr2WUgFVx91oifVG
X-Gm-Gg: AZFdTZdcdteJQXUB9y99X9ntOEL4XRj+7CELRu6Gsk+pcQhARK1q8CFkfIXYvUdC7S4
	e87gb8mIsANNUy5TYhlFloUas0uiviZAiXBzCVxu75JD9DlxZLkLmv4ihfZ8oQ/xFzN7anNGLxx
	69v1STUdHLLm22wHRAqeeIrICmdsQJRxq7bwgRf1L2xoyNkcVg3oc6RxaI1NV7E1ot78NcIzfHj
	M5BihJ6vVL+86O5Wg2r39TH5Utd10+HPIuL79+9DjcMZabH9QAHNKomNif5Rjiu6mFyet8tU5/v
	UenIWa0JKbnJIdS/P9VBLCJ72FennRnK8HHsZagGl0h5ky+YSTdOneQxoCr9aY0+dn7Z/h3Lobd
	Eg+LgVoEazC5/MEcklyWuhsw+V1RMni3aUGK8ZGSQilEgssiD1eicrtXk8aATSo0Fhpf2NPBiS6
	gdNDssXi4awoz8N7qPZOLvOqZb93rMbqOqd0LcC2G790TQt9iYZvOAKLd1YlxhOVOEOvZlqh95I
	BEaGIFVN1BITBoLtMOssuRjkR/m8tT1z6OUWl+5YY3bh8qzwMuUfpXQxq3qKxkeyLpmbxGdaRc8
	3SYOQlj8y/ebae65QPGM61d10U3cSyrZd9oGwUAoCyqHibWqxvFCFc+XNH6rYpyoiw==
X-Received: by 2002:a05:7300:339c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3875201916dmr1150953eec.4.1796361741997;
        Thu, 03 Dec 2026 21:22:21 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm3933330eec.0.2026.12.03.21.22.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:22:21 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Andrea Righi <arighi@nvidia.com>
Cc: David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Shuah Khan <shuah@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>,
	Hui Su <sh_def@163.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.5 0/2] sched_ext: idle: Don't stack a sync wakee behind a higher-class task
Date: Fri,  4 Dec 2026 05:22:13 +0000
Message-ID: <20261204052213.239229-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261120-scx-fix75-v1-0-254f782ff9b0@gmail.com>
References: <20261120-scx-fix75-v1-0-254f782ff9b0@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Tejun, Andrea,

Gentle ping on this series. It still applies to sched_ext/for-next
(05fb9c3599fa).

Happy to resend or change the approach if you prefer.

Thanks,
Hang
