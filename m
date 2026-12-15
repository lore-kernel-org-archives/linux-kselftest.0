Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363872;
	b=mFNOUsGKY1se+uJfQ/vKHMiRuCDUJ5BVPTiAepEsjo53GswUFkbHLcKPLad6znujTfT+
	 sXlYGr24hWriVxx95MQ1T6LXbB8lntowscAFbXziObXu8YN534vs5BbDoJC2iOqECC9rC
	 8EsSxGuiUmtNRdyrQ7+1qJb3muPuY6R4okwInpAxO/IkG/Dk9A3uTdhIcHDRSEpDARApZ
	 axUenZg//0J8odzXuG9ysNRu+bGf6KpABNqScLP+90rzxewUGdzzPKCfCH2EtidyXzi48
	 pRFXRw5DbIfVlWfL2eiPb2M5Nxnlmer2UOLOWDte8dFvDRuV6f6NvjM49qlVOXJps2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=EWGjZegnzFq7R1GVgcDrFoUADOnMLYdbhu8SF0aTvL0=;
	b=XdIhh4TMs31AQ0Z3Yvqc4Sy0tP/98+2S7ftV9bZwDIsLfhzz10uSAsnRTp7tmhAhD0N3
	 IDhaMNYsK62Dd5bD0+SqKK/7R5/UHNrsBhxMhDlOH92dLzlIsXnHw+XKjCnIhV+LpVeWn
	 Qlftmbwiq9MxXE5WRyVVSXBUs4Ww27JD1yNGWqySBAyR7NiWeTJcCCfyfHSZkdc0ZW4Bg
	 3nxhh3k7NWsQOzN1rjLPZjRwhSzbI/fspfgDWoK+yCC4WrMy3qaZhgmCjtGSv8UBAOAM0
	 uwZkUDrRvQ5jEJH6Q/qL82CAWpjrVOeaxAtAfN7HEZYTAbBhQlagvGkniC6kJuoPTrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=u9Nv6xw5;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAEC60A2637
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 19:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BAEC60A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=u9Nv6xw5
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso10646805e9.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 11:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363871; x=1797968671; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EWGjZegnzFq7R1GVgcDrFoUADOnMLYdbhu8SF0aTvL0=;
        b=u9Nv6xw5pv7tPhSNGTLWIziGRMOednOQlDIUz2bQAqfMB8+iixCFzNizH0zwm5Zql7
         lCN/j+PahOR3D5eNy8ELpfoz3g+Catoi5Xgfiw/icOXffODvG0Bs7M2ciL51PSyhoAvi
         RlYzl9twCzV9+IfL3x9As0S6BiMLGabKcV0BM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363871; x=1797968671;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EWGjZegnzFq7R1GVgcDrFoUADOnMLYdbhu8SF0aTvL0=;
        b=MWHCb72JSkPYGc5ewiBNACZXg9GfkO3I3gHpXqOoEZIJsguFCRXweaquS/1xfpNejS
         d1JiHlGMS7vmkXEg1bxTcNtRzLtqF4I96wbyWdls/77oQsSsvqAW5X7A9FSY97NnmWef
         dms5dDXXy/0uDg51kSDK9+MtRqs3HEgdEJS+flqq8RzF9Ct//5lLayrh+K0oazR3MvTw
         VgllKZ99OvFH7vr/HPCPykGz8Vgxerk26Ou8T22I8+XV6hitNSE/1nTpVSvHOPrmN9Ru
         bJvLniu4wEeYb96SLCXOGmAZTIQAR7A2ecqjCULn53TKk/Lk9nWgnZVHic1pesgpuqSr
         Q00g==
X-Forwarded-Encrypted: i=1; AL+hErHs5Unl4eCnEGZR/YHyQRNYrtASXjbMVXI+jAX+ep3fF8Enu3zaWTpU7NWzk9sOnMHdD5vGy+ZAHgdyT4f+ybw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJrkHnE0Vz2Oqc2wn5592EQ2md5HNxIkb1kzSH/2a1nHl/5Zua
	9pIU0YpcHNMYPEHdJwKAlkUdv+EBYsPCl+goWirtFgCH2xXrlvHAZ8k9JgoN+ACi0mo=
X-Gm-Gg: AZFdTZdIarQ1Okyw24qj3MTgF0xksddytoEHg7914wdzsTd/ullZgTjwa2aVgMNd+Rr
	S2nwVv2+uLF3sMVHPSlNyLiTjYhblCC32yqUyzbcfLe/dXqWV15gqFTJsenKsmSUtfgOc8AebK1
	wi98wxoNxetAIkX5YgNMW114ml316ciGmqG1UYQ354e6Br6P0p+iOniqZQfqmvaMdhyFKvVE+Fg
	DUAh073Eylta4Vm7tC1AJ/yzouxyzdsWg05uQyU47n7c/2vejt3WVYbgf0rlJJRs5H8OfwlMi+P
	ZkOtBzzwBK1gZ4hrBbHfjNkJW2NDcL9R7YnPUibVY4kaAcVAzgSdqfQF325jRmrzaIivesMWczY
	JfrbUDeajxgf9kq/iVQZZeIuKgjZd53rVh7yz5SFkOfRA9Fdm3n/NTB0M+GQiJ6OxuP/K2YmzLd
	p9BzpixyL/f0CE+9ab550CJfmv4FcN6SNBm1AqYovc+Nxg7L4vcKmmAbHFkoXzCY8XzLw3fKVyx
	GD60vGePPS6u4GOddx+GkPahKpbpW5xjnxvUT2+JO3dorksQi3RG19pnUjC9IyWxp0P1jwkEZx5
	d4IB6RP2xjBGD5C8Wl7FZFe6oSQm60S9CoCZvjGHrCsVx4rVuRMRUN9KU4OcxO67L7a0oAvUnA2
	4JI4neVH/Pj9mIyblxJgIH1g7MzOnLUQ0y3BHVwEp5OEo3dnvaHwG5Ok005DRjhaWIZMrBlF0nx
	hgRewD8T2Vl1+Pt0CHHcwA5IdIhq9IKFImBGrZrwJIWfXNV5HF5N/kEn98wKUWKXtsqj0F1Tb2B
	oCGcGPU4JNJNVwG2H3Ip8WOTWazreDlISFDBeuWeM2irw==
X-Received: by 2002:a05:600c:c166:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bd936b5204mr349475e9.7.1797363871012;
        Tue, 15 Dec 2026 11:44:31 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad3csm587243f8f.6.2026.12.15.11.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:30 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:28 +0000
From: Chris Down <chris@chrisdown.name>
To: Willem de Bruijn <willemb@google.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Gustavo Luiz Duarte <gustavold@gmail.com>, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com,
 john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com,
 Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
In-Reply-To: <willemb.3797069e8d1fa@google.com>
References: <cover.1796594604.git.chris@chrisdown.name>
 <willemb.3797069e8d1fa@google.com>
Message-ID: <ayGYnLglOcwY05Jo@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Willem,

Willem de Bruijn writes:
>Please address the shellcheck failure in patch 2/2 (SC2154 on ksft_pass
>in netcons_console_name.sh), Sashiko's Medium finding in patch 1/2, and
>Gustavo's design feedback on Lore in v3 (with an explicit net/net-next
>prefix).

Sure, will do all of those in v3, and sorry about the missing prefix. It
will be for net-next, since 0d97bae9abbe ("netconsole: register one
console per target") isn't in net.

Thanks!

Chris
