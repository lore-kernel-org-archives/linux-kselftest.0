Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765833;
	b=rUfW38LOgtyhNdRSMOgcx6LQqmPakWbqsjOREySTBrDh0cs6hbesT7/A2luVfHXfscHI
	 ygV9XZaliE6qs+AkIDnTYaUZ3Xhys9cE06neN+mWaFVO26Gcbilo97J95qrNnxmgScSNb
	 OXA9RPkhgdCbabC/Dp4+1B5kJF3z+GSa8gujJfzjUX7l1bpq0SQOma/vSlkWDf1hAm3oX
	 Qw/CmySxR5FHfmt2sLenv0eSo+5TgcuMP7gjSIpcZ3f4KRooRtBtkP3ypsBJVF3fyzuQl
	 4B+MVi9eB3YRl49iU1XaNI10iAj7l3hiAhNEa9JYiJlWFlN9yw2+/R166MKp44vXSdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
	b=wrolO/r0Z3n9WId72e954uNwjHBLoWAtSDRQdNIVzC+n2Frsv9he6feJGvxarBDGpzu/
	 8LjqB+z5TE5vmynNv25JWMx3u/LoPU3ADddMZZKSWQCCSUZD5vDQQbvoo9/791hzpkupR
	 QoNNZX2ODCm+Qu1HZEj7y8GmmqzdVaYpb1nwuP1aciaew+c4JNz4Jdj78KUq4yl2w4RzM
	 iCCwTNemHe/UCX+QpwexErq1JcGjB2CjtS29uXkqIWo8hSQ+75la5LPtrfjiV9yDewJQm
	 cLG1iKaOo9MW9NvRXsRZcsQWnG27IV896V5a0DHpNqQJJwG0wI40QDZuRC3/bmIqd9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="IyPLt/Xk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4C6606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 21:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C4C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IyPLt/Xk
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso2043975ad.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 13:37:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765832; cv=none;
        d=google.com; s=arc-20260327;
        b=OSmy3q7GMojSPZwIt7zs3Z/LrzQQsMTXRWSV5h3/dbV+nqXQ8r91y2VHeQYpRP7x5P
         TXVDqVb2rkxTcwZWdh0XYK8ELjjY0M9YXK16l9gXJEryk2/dM38luBK6JgfI5Lfv1JX/
         bKNDMk50depdtPtAD+tPREjVdWY+WYOnoVVr0XLhN9GloCgfdlIOn63eaG1HKAIH0VW5
         8Qx7+GhSCHD8YG26Gi7cWzLg0XRiRraYUaVcCGM19z9SPD7wuS+dpdozB9tERrCaL1Wz
         Ie96vBz2PS9lUNj04HriPW5dmPKFBryC8z+upun7gT1LKT+PO6wlM5bn2iyR2136s6rY
         c6GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        fh=vyn21wispX7TXMgduvJ0sM9bhhjJgZqKp3WpiIe9JJc=;
        b=I13OReUTEUIQdCRJCuqyXDV/QKAevFNC3rlyEP7ez8C0Kr2mS5Bs9zg4VXibYifcuS
         hNRWDgboPZ+gKarBXPBHpBsQkLyao6HJkQ56XxOt7WiuLwfThGVy5M1/YPp6iyt/L6MW
         ii7eQ6VKPkuljgF5AxyRbWM64kd4M7BUAx+B+8j7GNsYtAL/NFGJoVar4MU574b1CDdu
         InZulvpE4cFNwMC0GHkf3jf4QivZZIs2oqCuERIvJY5yfHg+xgre7enyVsckSjuONDvj
         nbz/ZGhnhwYnImlfthFJRsSWgvOD7bH9MjqVngsbQx6aCAMdEZSk7JWjY28lQbLzfTLF
         5W3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796765832; x=1797370632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=IyPLt/XkbFncc3z5CqaiXhMaoLvcXYfSaeJ+5FwLNgP1bHOMA/hSndNmNax9RYzl/t
         IvTf1x37vV5tnpfTuCHKzY7AilyS+4ymUp4pTiLmGFFOWNIzNGX8ENnio6p9f6OInsKi
         jdHGc5OJ6ShJe1+vQhB5DdQ9hiLtuKc6Ui7KEKcPMh8k4slVeNrzvobKkPr0ix9B9Y/y
         mUlyMXnnAmoe6qFrxon7a5Av4j1bCBIbNZw+5DTMbIdrDtvFeWyM3WVsxwWRJ7b2TgAX
         YvtEqkcyxhLPZtklb/TzFkYR4KJ9FZjxHk7OFFCj15dj0LsR5RARK8oOiO2OudynQADO
         BtJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765832; x=1797370632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=YpVYqk8j2P/6EUroIuq5TpinO1MHI2FkEsuZJtXv9orJ0Ikja0QkacYEIrrdUADV/p
         UXDSambEyOOtllyKGARIfqMAu9CEJJm+QpT/7+b3HK1vtZc3jkhvfi44ZWTl9gdlnLBj
         bDDx4oLXMjA50XQnkR3iIn8g9rBYVGKiXEJnrPE9fr0u81gPfyo15f1/BBGzT4F8A/Cq
         U0wW1+/NHl8+nAV8So4AeLdaNixIk0VoOoel50eVFcvRcbKGTE7ZgB/DJuocsjqUjfzH
         3daFUzLvKTd0oTIzsRH7FINCEExygeJIetos4DdsD/Z6opn53wMA8LDFDJFbjiQ+v63K
         oqig==
X-Forwarded-Encrypted: i=1; AL+hErFk+37p+TWIIXrnGjVB7Wg2StcmqTdPzf8CqFE+pfMkKZOL6+5Rn+FbhPvLRDEIQUT0LLgQcpkvtB941l360eY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEzVk5U/eK9p/lRtruhfCUjZ8fLBGoI73Hg7KWPgD8nn3A3EFk
	OiuqXJYJxBBpIvH9a4ubPYMWp5EHOgG0y/PuDH6mvAJyN7BauLM3YncPltf4Etb0qSpNLvOykbZ
	z0MHRe01BisgV4TJPHVrSp87Ixzyimm2Uf3Mc1ArD
X-Gm-Gg: AZFdTZcJ8EvC+GGayxfTJ27YT4j6/PnHpllIUlORFD0oi+7e82NyvhmaoN4sLRUdNJ1
	qLIDfNhIinFkpwOrcltSpp6U+Cy9P+Zx0XE4sVmEGuE3j8Tds2cIjOFy1Lgs2fAbFemLw4gp36W
	1FnY0qDL/O1OxhvqlFArf6lnI32LFTQb96Lbx1VrdO7r6lE5+1mGZY1NNXEvNXWFANvrPlC/Sih
	OxLJHGBxw7Uq3ebZ3ffgeLi7PuK4HYiphQqE9rOO0r/l+3/1KnOg6D1htOZiZb6IOlZUqjYiYyE
	RiGglKXcTAOuYSvpJARddf4ORDoXtJx4rHfG7TXdOOTAo5L7QE3IEogDNXkGXOVV0AtamtIOuP2
	42tbP2txCZDIvohhFGPm0rA8Ys+Lyqc663hk2oz+V8Xu4q4kuBBJYwlZk/fsEF8Myl94V
X-Received: by 2002:a17:902:f291:b0:2f3:ff8d:10fa with SMTP id
 d9443c01a7336-2f42c58b877mr3098845ad.36.1796765832386; Tue, 08 Dec 2026
 13:37:12 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com> <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
In-Reply-To: <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:37:00 -0500
X-Gm-Features: Aa3M54oQWLI2kT0fA5VcihjQJeV0x059coQjZHZFc4LAXIQBXjbZ8lO2rGtbJwo
Message-ID: <CAHC9VhQYLnBMFKHxnc29sOuMXbujCHX=v4UXx3nF0nB9iiT3Yw@mail.gmail.com>
Subject: Re: [PATCH v7 11/20] digest_cache: Populate the digest cache from a
 digest list
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, mcgrof@kernel.org, 
	petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com, 
	atomlin@atomlin.com, akpm@linux-foundation.org, wufan@kernel.org, 
	jmorris@namei.org, serge@hallyn.com, stephen.smalley.work@gmail.com, 
	omosnacek@gmail.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, 
	selinux@vger.kernel.org, linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, 
	zohar@linux.ibm.com, dmitry.kasatkin@gmail.com, eric.snowberg@oracle.com, 
	linux-integrity@vger.kernel.org, pbrobinson@gmail.com, zbyszek@in.waw.pl, 
	hch@lst.de, mjg59@srcf.ucam.org, pmatilai@redhat.com, jannh@google.com, 
	dhowells@redhat.com, jikos@kernel.org, mkoutny@suse.com, petr.vorel@gmail.com, 
	lennart@poettering.net, kgold@linux.ibm.com, linux@weissschuh.net, 
	Roberto Sassu <roberto.sassu@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:01=E2=80=AFAM Roberto Sassu
<roberto.sassu@huaweicloud.com> wrote:
> From: Roberto Sassu <roberto.sassu@huawei.com>
>
> Introduce digest_cache_populate() to populate the digest cache from a
> digest list. Call it from digest_cache_init() if the inode is a regular
> file.
>
> It opens the file, adds a file/digest_cache pair to the digest_cache_file=
s
> xarray, so that digest_cache_from_file() can retrieve the digest cache fr=
om
> the file, and schedules a work to read the content (with new file type
> READING_DIGEST_LIST, so that it can be mapped to a new hook in IMA; for n=
ow
> handle it in SELinux and IPE). Scheduling a work solves the problem of
> kernel_read_file() returning -EINTR.
>
> Once the work is done, this function removes the file/digest cache pair
> from the xarray, calls digest_cache_strip_modsig() to strip a module-styl=
e
> appended signature, if present, and finally calls
> digest_cache_parse_digest_list() to parse the data.
>
> digest_cache_strip_modsig() does not verify the signature, it just preven=
ts
> parsing from failing due to the unexpected data. Data verification alread=
y
> occurred during the kernel_read_file() call.
>
> The -ENOMEM, -ETXTBSY, -EBUSY, -EAGAIN, -EINTR and -ENOKEY errors are
> considered transient and cause the INVALID_CLEAR flag to be set in the
> digest cache, so that dig_owner is replaced at the next
> digest_cache_create() call. The remaining errors are considered permanent
> and cause INVALID_KEEP to be set, so that dig_owner is kept in the inode
> mark and the population is not retried.
>
> Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
> ---
>  fs/digest_cache/Makefile         |   2 +-
>  fs/digest_cache/internal.h       |  26 ++++++
>  fs/digest_cache/main.c           |  37 +++++++++
>  fs/digest_cache/modsig.c         |  67 ++++++++++++++++
>  fs/digest_cache/populate.c       | 131 +++++++++++++++++++++++++++++++
>  include/linux/kernel_read_file.h |   1 +
>  security/ipe/hooks.c             |   4 +
>  security/selinux/hooks.c         |   4 +-
>  8 files changed, 269 insertions(+), 3 deletions(-)
>  create mode 100644 fs/digest_cache/modsig.c
>  create mode 100644 fs/digest_cache/populate.c

...

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 3f4a6ddee322..f294a47586e9 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -4528,7 +4528,7 @@ static int selinux_kernel_read_file(struct file *fi=
le,
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(READING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(READING_MAX_ID > 9,
>                          "New kernel_read_file_id introduced; update SELi=
nux!");
>
>         switch (id) {
> @@ -4565,7 +4565,7 @@ static int selinux_kernel_load_data(enum kernel_loa=
d_data_id id, bool contents)
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 9,
>                          "New kernel_load_data_id introduced; update SELi=
nux!");
>
>         switch (id) {

Instead of just bumping the BUILD_BUG_ON_MSG() test, we should add a
READING_DIGEST_LIST case to both selinux_kernel_read_file() and
selinux_kernel_load_data().  In both cases the code would be just
three lines, looking something like this:

  case READING_DIGEST_LIST:
    rc =3D selinux_kernel_load_file_file(file, SYSTEM__DIGEST_LIST);
    break;

... you would also need to add the "digest_list" permission to the
system object class, but that's a one-liner in
security/selinux/include/classmap.h:

  { "system",
    { "ipc_info", ..., "digest_list", NULL } },

--=20
paul-moore.com
