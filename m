Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109291;
	b=tVk2bjMXBGZ6IDaAJMoao3vhmYdCqSceRlnijs/JvWrg/1EsJH8huazhPtI/QuDG35ii
	 O0owOrejhMHarlyHZQPStsIRkLRNufy26m1L6ZR7mTXrOpPcWGKXI7x8sTIHsz+AwunXP
	 EYRUG10lGe1SsMuRZ9yMvqFzhsKVjFxJxXDF+NzqHeJ+sPSm2MtJuTBtQBRrBtQg/5Emq
	 buZk/giB25/0lWtbYZBU87OvKEl1OKz/arO3oLvpQH54hX3Vnv6Z3fduDVhrzFzStqV5+
	 1lLrqgzwySz8MKFvVcO7xgyoklkf3FUD2481ac/XoxK3f3V3HMz6i3E+s1huKNvqGCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3r7g7w8Sppyal3VKwdW/gDHMdbA7ZPC+yIMulFe+7Y8=;
	b=nbzgT4+l3IfrawNwBHe5pWuMKjkYlhvus+vObNjnj7oCrGSLFwU7xFO6BijFPeywu3m9
	 HJmlJ/e0JLePpF+PkJBXgTpaE9cAFeYkTG46bb+gSd7SpiNIuZ/eH/wWaE6LvfXn5r0KM
	 wn46Ct4tL6Xay+/Tuo453lFVejG2qnTJ8ITwWLM2eqTLf//PQQvNWjf+K67ZiyMUw/sQH
	 qJNFZjqIjZgzM9ssgqm5+tQMpqBD7+HmPGcraoqLH+SNmGz6oWwQUczdV/SojZDZDVAhX
	 7liIL6dZrKa2RMaxPOfWxvBTPPNNH9Gmc3sPBVj0SFmjgaGYqraVf8UitK4TKvAfybg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPEhV7C;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9EA606A69E
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 07:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9EA606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPEhV7C
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1ffcso1573468a12.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 23:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109289; x=1796714089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3r7g7w8Sppyal3VKwdW/gDHMdbA7ZPC+yIMulFe+7Y8=;
        b=JvPEhV7C4yZUqUzlVf22nRrKpoHF2+QQth5DQJ3bapk4KPGu4uix28dzaozIxB4qNK
         9GXCOf24rSA9PHt4wYs2dWFUmBabKMgcb9Ep7Ivjj6Vj/KPUgbGx0v569vdoDxwugXdd
         Xsp1wxgptuUdLaFC6hxck6wu77AR/7Z9DaOZ1BkEiFeGzCMrdlYWMvbKye93bVYd+/i3
         qM1dUgvId+tceFS7oF+uNTDDCKupWqGHnPQk7vAceNrUkwdBJC8DQlAi8BDhEIprC0DZ
         utyzMY1Yl1JYwcsvuCiT15pHxDz5Cq8IMBruO5IbpUFNf9TWWal61M1+9HSpeXqydahk
         iwzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109289; x=1796714089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3r7g7w8Sppyal3VKwdW/gDHMdbA7ZPC+yIMulFe+7Y8=;
        b=Ok9WrlZor5wlH2TKSdH2M5GtLacyzANPNey7XQgmzJ1iL6Ukf1mNUhjmkOYoMjqwsr
         ZS/3Xks5F/6lqXm9rg95+tJCtu9OPvJXE7cQoxHoSJUxDDAQiPQGDpSUS+Ns44lqGUx6
         bTq2WdpkIiB+WHqZLRsx5GozAidlOCtoAoqPotWy4tenA17a5s1P7qjSJysrjbyzMdTx
         NUDMGNp1BYwvNWXKkTytWhBg5NeyVEnA3t8nCzUc7VNnKX/Jyk5ugRsIkDgz4TzZymaw
         pLvH7SXFcL0fLHViEFuswH1/VFzaEJ97Sbo9QMT2bEXYOBn96H1+3KBhjcVcYq+tWztS
         dVSw==
X-Forwarded-Encrypted: i=1; AL+hErHheSs0aajTMkbZKkj0NCHnuYKxdvvPQUsdDizoWVDeEdiMcZYElfYIWvrXx8P3EAaQ17hHf/kuDA7VcLtxZT8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zCHv4XTHx4SyG2n+xdhinNhSz8+wexkoN0ucBrpbYq81Yz+nh
	XDv1mde0xtVOzZxRB1Xlj+T+gI2yRjIhmip0zvrTKdJaebc7hWKAh5b8
X-Gm-Gg: AZFdTZdBctb7I7QQEhcXW/lREzCJu/hPIfFo17CTI3XXouYQ17OSzHKnqdnweV6L+4I
	tX54cJluNO5Un68eNrPxTfHWypYFIHR7XPe0Z1YuY76cxUU38bo+f/ym0vy0KkVozMUC9zPSak2
	s0+y2He1Wvse1/mCZywDtx1CMeQAXP84FNJpdA+bruMEQHNp1jNbVHLGOlfLbAzWUWlxj1z5I0Y
	p6qwzDFTFapeQ0cWneT7txfXbs0WUHDJEZrEo+92/rFl23XBPS2k8CDexFcoXFMrXfxwp1WQcY/
	v6Ch69hJ9hu3Hj/f3omeFdbEMU7/zlhDmlCAt0+bRHppT2XLi9haEMakVmF/QIK1qEIe/hrJR9Z
	rl1G92Hx8zQmzRaydw+oFrcrvUFA5k8PyoVVL0wC/zf+xsmiqcnkBNjZItANeK/xW55s+1yWDkv
	ezdjM9UatbKosIRRu/MVro/3Ha6jFjjY+E3Rv2GJ5MzJUJXcmDXaw/HKQhl2TZLvN8hthy2ZfOb
	UIJ8NGQXA3c2/MMhOOnEcAx9lyC/+z5x6STqGetRcDIHQvYwF9HmCm3WsDQoXEGm4mStWdclfRV
	ypttpofBD4JzQdLUypyDa4GGzhSZFYt8rmr465PeGVf6uUKT131Z7K4maKG9FKK1lgy1gTk=
X-Received: by 2002:a05:6402:1501:b0:6b7:c8fb:53cc with SMTP id 4fb4d7f45d1cf-6ba37c90e31mr24108232a12.1.1796109288721;
        Mon, 30 Nov 2026 23:14:48 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm15338010a12.4.2026.11.30.23.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:14:48 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: willemb@google.com,
	tianyi@cloudflare.com
Cc: hangbin.liu@linux.dev,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	emmaonana18@gmail.com
Subject: Re: [PATCH net-next v7 0/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:14:39 +0100
Message-ID: <20261201071439.7704-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.18c9c8b6e72e4@google.com>
References: <willemb.18c9c8b6e72e4@google.com>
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

On Sun, 29 Nov 2026 09:42:56 -0500 Willem de Bruijn wrote:
> This no longer applies cleanly to current net-next due to recent
> changes in tools/testing/selftests/net/veth.sh; please rebase and
> resend while retaining the existing Reviewed-by and Tested-by tags.

Done in v8.

Thanks,
Omokefe
