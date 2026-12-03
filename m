Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264936;
	b=hPuAilpfy3dB0t6lRdc2BVTU3oQsC7cHtxounJx0FdmPadbKfqj3WQ3qNahvYl5bmtOx
	 Ku6kY8/u5I8uxUyvqsuY9DZF1Wj/Ii0HECSbUEblwlb5kqxHDSRgQBGZioBXRYQm8TcfG
	 waPV2WMxS4CNCRdYCeGxSfb6NwS7Tgh1fD4YUsLpQscDS7YwYdr7TucnxVlSWJvta/GaA
	 GWavKlF9ZNlAIpjD+7wnvhR/mxtbBdTej+OxHw5AcrF2VLu+2QY3CGK6jBgbESGg74cf7
	 GSXx0I7LsqPO5JcNzi7C8CHc/CFq48B5Nu/jypErbBFFV1djbhls4Jn7/gOoh359pDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JS897tHbmdAjPpl99rc6ZGT+NM23HyEUaIfhBb6P8I4=;
	b=r+nXyN4XmR5aSZ0NaHIsmMYwP4LJKjGaX/2S8db5nSXF/3N47q5BoCSoNNBpluMaomGL
	 I058/6LxWgastdDcKigxVC05m0INTMo4eD3CuMtW7+YVUce/TZ7Ko/hVL/Wgi6QfGza3M
	 9tzUnGwqe43wzlf2VjU1voW7Q3KqkRA2ZX5mrsUhNk/vXi6QBPYl4BqjWHSPG3yzRMcK9
	 A9DHP8iBwE+YWxT1kVdSPU0q1GDVtdUiUMltMDZKiJAOK3CLuNFHV1z8JlzDkvrmalEzJ
	 5u9XcxdPeMXsGuxwbnrd0KlBdJyS1qwn/e9YrphwXim/hSznUxEVcD6iffsTnhwbiFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MhFOB79j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27217606A32C
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 02:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27217606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MhFOB79j
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ad0102edd4so123802951fa.1
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 18:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796264934; cv=none;
        d=google.com; s=arc-20260327;
        b=c7ALD+IjdbC+fQhqmERvjzq52wf1H/In1nzVHLKotExa4kr0QlPSnxlud2JNzeeo1F
         heL+tVDiVpO5ArM6aTNOegjw26HFBvuDMHUaOYggZuKprl3Z0cahmodwkr/bX7ceGGoq
         3nMhmi4vJDDDq6p4PcAu7DXj4F3EE92Getmc74euxaIenBgswQfzqA27LTnfn6WfrQmv
         DOO+n7k3KqqXvQEe+R6asf5akscImUc9TVrlw2skel+yLqD+mi4SjpkRLHNN5zNyWbDg
         hB33LmC8Se5wT4kJxVQHG90a3C4su20WWhD0VJnrfxd/GgiFCbEv9PaDxhSFtbwkchar
         Hoxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JS897tHbmdAjPpl99rc6ZGT+NM23HyEUaIfhBb6P8I4=;
        fh=E72UhnM3aQl9xjZQxPTXspS1pkRtxEBIwVa3oYPTqs0=;
        b=emz/OvRnGmHQHc1c99QH3YJkFlLK9kbuF13kog16GCxv7BpBdNs6Jj3LzQKsjUJiGU
         zxHY7e+nNFiBqEeb1b9xq9Ff85kFmdraxO6jWQ3qc3yCELUuPndh1KLJyIi8EhND82ED
         IPVUxEIbjh1Rr3bwKAvU2idMZRp6UWVd7a9Hhc0ffntJiCx6hb+bpJaXBhSW6O99WuMb
         3I8Jgx4fGYW58ac3VRhpFFgRwCnsxd5W+I5JiMs+ZaRyJiO/+Zvat3UTIHRyscfxEa88
         iLmAfqE3K9HpGg+PpLiYllyH4d3XpznZiUO3YBsYYpKUJSyoTRZunAh0Um/2TqiqnLJy
         rzGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796264934; x=1796869734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JS897tHbmdAjPpl99rc6ZGT+NM23HyEUaIfhBb6P8I4=;
        b=MhFOB79jr7+ghzmIG/rAgjo3y44MoPMNJQVnlSEkgLD6u3h1zCxF++ktPMcHR0U+9m
         O7qhhSMLFJ4e9Nuz3Ebn15RdeDj+S8fVtVQEcNGr5xLx+btXuxXJ6W/mIYuHv2nt2gm8
         HYeTJw3JaZYm/0oQ0+gYMj+vbi4iW8NGtTQX/A9ZxXz46E3yY3t0542/8oYxGTPNHlIu
         DFeXSxSM1l6WUB/wXHNHZZRd22tg4xagrre+7N7xtEKHpak2Gua6haE3tDTQ5Q8e7i71
         P0Pk3xot8ieqTvNsIpjANCUALYUoKeyIs7SAJufupDbSNyHeQlwWWImV3OjUCP9f8+pn
         tQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264934; x=1796869734;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JS897tHbmdAjPpl99rc6ZGT+NM23HyEUaIfhBb6P8I4=;
        b=Thdvx0S7G+aHEpHoG65qKL8V4jD58vaE/BrhL/9ocWH42i/WyhXMBLNwJpk2pw7LxN
         Nf5v3QqpS958ksgnJAq1h2gvOS4R2fAo+XGCIkhu3eVIE0cURZhD5dcKF4AwaK0VDVO9
         +GRlyDjxhVSM3D7pmmr5dGUQd9thcYiYQ0ZJsXSaeZFBSPr3HbA/N1xbajiRz+nq/IXD
         kmHKRDE4hjbzVJSln49D7s94VFsVhnMk7iojIObU3k0Q5rOwrM+daPSxu/FgCOxl/Rre
         sa8JwKCOEWPZeEEIvt5NuszwFbWNSKGB2Qa1fSf2SuY54AdVoapip0Liqh4QAZArtI64
         kbyg==
X-Forwarded-Encrypted: i=1; AL+hErG8hapUfBKztgHX1GoBYSrlBHQaaUpYpJEdKMTS97t0TIG6QXqw2tHd5LVx1BNL8os+VaTWX5jMernQvl7Mdhw=@vger.kernel.org
X-Gm-Message-State: APuU4Z++dB6g147GF/71XYQAmvvTZJg/jctKARjVGF+9T3JQ0cxAjaHx
	w0d2A5BJGR9jbekfiP3cc0tyYlLzi/bFdCRpl+kFmcdxwR5JTabswhQoMQWZKlRCrndvxCfjZia
	ygJ6rPYYUAOr1YepldYDKCTcl0RM1Mf98HV61WSEp
X-Gm-Gg: AZFdTZd/hgCB85pU2yNUf3HUwFbcDrtRL+1k5y6xe8jwTN6Fe87bXVsOxljXTBMozZi
	INs50BVssEIxKPTy4NEZL8LozNgW7dLvcTJdxlQBujMIjYkmwzqO2Zr0I2DUmhhz8WQuQFl6Wdh
	5jVRDPISHRpGsQhhlfyQt3fx4JJZ3NyDoBVbgt3b7Bi/WAJecWEwCrJ3Aa2MTvjVszRRKa3bl+V
	7q0JDNUPJqquQjGPsuVfdKfgqKqsrXypWsObiO3JcrfxPhGST0GoCaSFpod87hE+SFFDBR39/5m
	iomsp9Q4qSqm4WKZToxvPWhE801CLAOcLB+nlM+pynuMrQgKiVX6vcXm5C8Cb4swtJUItzUpLME
	lHdBcE7I4zv2SVMjJIkaQtIu+HuVrzrDsJSXgM+b5/0KTPJds8wZCdBrWA2EyXrQVekAup56uAE
	4PaYDyYjMtL4+HQ0oBm5j21MUFrlkmqzYCVr1Z23Nyfs3JBNo/DL3uq4lR0AOs7XeCCfcgT0wax
	UGP75fkRfinnxHgJ2xZxaX5uDuiiIYe6vE=
X-Received: by 2002:a05:6512:1320:b0:5c1:a8c0:620f with SMTP id
 2adb3069b0e04-5c1bc817e34mr11762152e87.50.1796264933730; Wed, 02 Dec 2026
 18:28:53 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124175824.60470-1-tianyi@cloudflare.com> <20261124175824.60470-5-tianyi@cloudflare.com>
In-Reply-To: <20261124175824.60470-5-tianyi@cloudflare.com>
From: Willem de Bruijn <willemb@google.com>
Date: Wed, 2 Dec 2026 21:28:16 -0500
X-Gm-Features: Aa3M54pTGcjoDRnBxK5pzVEpxhqNj0CcV8hF-8iXQBkq8S2hD8eWoMN7iLO1NC0
Message-ID: <CA+FuTSefrAdk7RRv+GAYaW6n3ZEohJhRDBY35pUK3S+3p0Dgjw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 04/11] selftests: net: add flag to send a
 frame in xdp_helper
To: Tianyi Gao <tianyi@cloudflare.com>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>, David Keogh <dkeogh@amazon.com>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	David Woodhouse <dwmw2@infradead.org>, Dragos Tatulea <dtatulea@nvidia.com>, 
	Nimrod Oren <noren@nvidia.com>, Alasdair McWilliam <alasdair@mcwilliam.dev>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Magnus Karlsson <magnus.karlsson@intel.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Alexei Starovoitov <ast@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Breno Leitao <leitao@debian.org>, 
	=?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>, 
	Danielle Ratson <danieller@nvidia.com>, Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	kernel-team@cloudflare.com, nh-open-source@amazon.com, 
	Stephen Hemminger <stephen@networkplumber.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"Remy D. Farley" <one-d-wide@protonmail.com>, Amery Hung <ameryhung@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Andy Roulin <aroulin@nvidia.com>, 
	Anil Kaushik <anilkaushikwireless@gmail.com>, Demos Ra <demosthenes.ra@gmail.com>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Hangbin Liu <hangbin.liu@linux.dev>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Joe Damato <joe@dama.to>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Li RongQing <lirongqing@baidu.com>, 
	Louis Scalbert <louis.scalbert@6wind.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Martin Karsten <mkarsten@uwaterloo.ca>, 
	Matt Bobrowski <mattbobrowski@google.com>, Michael Bommarito <michael.bommarito@gmail.com>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, Song Liu <song@kernel.org>, 
	Thorsten Leemhuis <linux@leemhuis.info>, Wang Zhan <wang.zhan@smartx.com>, 
	Yonghong Song <yonghong.song@linux.dev>, Zhou Qiuyue <n0ps1edzz@gmail.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jeff Layton <jlayton@kernel.org>, 
	Tianyi Gao <tianyi.gao@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:59=E2=80=AFPM Tianyi Gao <tianyi@cloudflare.com>=
 wrote:
>
> xdp_helper only binds an XDP socket and waits. Tests in selftests/net
> have no way to send a frame through the AF_XDP TX path.
>
> Add a -t option that takes one Ethernet frame in hex. With -t, the
> helper also creates a TX ring, sends the frame and exits. It returns 1
> if sendto() fails. Without -t, nothing changes.
>
> The test passes the whole frame in hex, so xdp_helper does not need to
> know about IP or UDP.
>
> -t binds the socket in copy mode. Copy mode sends the frame within
> sendto(), so the helper can exit right after it. In zerocopy mode,
> sendto() only wakes up the driver, which may send the frame after the
> helper has exited and closed the socket. Also, the extra headroom is
> added when copy mode allocates an skb for the frame in xsk_build_skb().
>
> send_frame() follows tools/testing/selftests/net/lib/xsk/xsk.c and
> tools/testing/selftests/bpf/prog_tests/xdp_metadata.c. XDP_PGOFF_TX_RING
> (0x80000000) does not fit in a 32-bit off_t. xsk.c also passes it to
> mmap() without _FILE_OFFSET_BITS, so xdp_helper does not define it
> either.
>
> Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
> ---
> v3:
> - Bind in copy mode with -t (Sashiko).
>
> v2:
> - Exit after sendto() and do not wait for the TX completion, as
>   xdp_metadata.c does.
> - Drop the _FILE_OFFSET_BITS define, as xsk.c does.
> ---
>  tools/testing/selftests/net/lib/xdp_helper.c | 83 ++++++++++++++++++--
>  1 file changed, 75 insertions(+), 8 deletions(-)
>
> diff --git a/tools/testing/selftests/net/lib/xdp_helper.c b/tools/testing=
/selftests/net/lib/xdp_helper.c
> index eb025a9f35b1..e17768816032 100644
> --- a/tools/testing/selftests/net/lib/xdp_helper.c
> +++ b/tools/testing/selftests/net/lib/xdp_helper.c
> @@ -19,15 +19,65 @@
>
>  static void print_usage(const char *bin)
>  {
> -       fprintf(stderr, "Usage: %s ifindex queue_id [-z]\n\n"
> -               "where:\n\t-z: force zerocopy mode", bin);
> +       fprintf(stderr, "Usage: %s ifindex queue_id [-z] [-t frame_hex]\n=
\n"
> +               "where:\n\t-z: force zerocopy mode\n"
> +               "\t-t: send one frame, given in hex, and exit\n", bin);
> +}
> +
> +static int parse_frame(unsigned char *buf, const char *hex)
> +{
> +       size_t len =3D strlen(hex) / 2;
> +       size_t i;
> +
> +       if (!len || len > 2048 || strlen(hex) % 2)
> +               return -1;
> +       for (i =3D 0; i < len; i++)
> +               if (sscanf(hex + 2 * i, "%2hhx", &buf[i]) !=3D 1)
> +                       return -1;
> +       return len;
> +}
> +
> +static int send_frame(int sock_fd, __u32 len)
> +{
> +       struct xdp_mmap_offsets off;
> +       socklen_t optlen =3D sizeof(off);
> +       struct xdp_desc *desc;
> +       size_t tx_sz;
> +       int ret =3D 0;
> +       char *tx;
> +
> +       if (getsockopt(sock_fd, SOL_XDP, XDP_MMAP_OFFSETS, &off, &optlen)=
) {
> +               perror("getsockopt failed");
> +               return 1;
> +       }
> +
> +       tx_sz =3D off.tx.desc + NUM_DESC * sizeof(*desc);
> +       tx =3D mmap(NULL, tx_sz, PROT_READ | PROT_WRITE, MAP_SHARED, sock=
_fd,
> +                 XDP_PGOFF_TX_RING);
> +       if (tx =3D=3D MAP_FAILED) {
> +               perror("TX ring mmap failed");
> +               return 1;
> +       }
> +
> +       desc =3D (struct xdp_desc *)(tx + off.tx.desc);
> +       desc->addr =3D 0;
> +       desc->len =3D len;
> +       __atomic_store_n((__u32 *)(tx + off.tx.producer), 1, __ATOMIC_REL=
EASE);
> +
> +       if (sendto(sock_fd, NULL, 0, MSG_DONTWAIT, NULL, 0) < 0) {
> +               perror("sendto failed");
> +               ret =3D 1;
> +       }
> +
> +       munmap(tx, tx_sz);
> +       return ret;
>  }
>
>  /* this is a simple helper program that creates an XDP socket and does t=
he
>   * minimum necessary to get bind() to succeed.
>   *
> - * this test program is not intended to actually process packets, but co=
uld be
> - * extended in the future if that is actually needed.
> + * without -t it does not process packets. with -t it sends one frame
> + * through the TX ring and exits.
>   *
>   * it is used by queues.py to ensure the xsk netlinux attribute is set
>   * correctly.
> @@ -37,13 +87,15 @@ int main(int argc, char **argv)
>         struct xdp_umem_reg umem_reg =3D { 0 };
>         struct sockaddr_xdp sxdp =3D { 0 };
>         int num_desc =3D NUM_DESC;
> +       int frame_len =3D 0;
>         void *umem_area;
>         int retry =3D 0;
>         int ifindex;
>         int sock_fd;
>         int queue;
> +       int i;
>
> -       if (argc !=3D 3 && argc !=3D 4) {
> +       if (argc < 3) {
>                 print_usage(argv[0]);
>                 return 1;
>         }
> @@ -94,9 +146,21 @@ int main(int argc, char **argv)
>         sxdp.sxdp_queue_id =3D queue;
>         sxdp.sxdp_flags =3D 0;
>
> -       if (argc > 3) {
> -               if (!strcmp(argv[3], "-z")) {
> -                       sxdp.sxdp_flags =3D XDP_ZEROCOPY;
> +       for (i =3D 3; i < argc; i++) {
> +               if (!strcmp(argv[i], "-z")) {
> +                       sxdp.sxdp_flags |=3D XDP_ZEROCOPY;
> +               } else if (!strcmp(argv[i], "-t") && i + 1 < argc) {

minor: if respinning, probably time to convert to getopt.

> +                       sxdp.sxdp_flags |=3D XDP_COPY;
> +                       frame_len =3D parse_frame(umem_area, argv[++i]);
> +                       if (frame_len < 0) {
> +                               print_usage(argv[0]);
> +                               return 1;
> +                       }
> +                       if (setsockopt(sock_fd, SOL_XDP, XDP_TX_RING, &nu=
m_desc,
> +                                      sizeof(num_desc))) {
> +                               perror("setsockopt XDP_TX_RING failed");
> +                               return 1;
> +                       }
>                 } else {
>                         print_usage(argv[0]);
>                         return 1;
> @@ -119,6 +183,9 @@ int main(int argc, char **argv)
>                 }
>         }
>
> +       if (frame_len)
> +               return send_frame(sock_fd, frame_len);
> +
>         ksft_ready();
>         ksft_wait();
>
> --
> 2.56.0
>
>
